#!/usr/bin/env scala-cli
//> using dep com.lihaoyi::os-lib:0.11.3
//> using dep com.lihaoyi::upickle:4.0.2

import os._

object LogReport {
  // Regex mapping standard Common Log Format pattern: IP ... "METHOD URL VERSION" STATUS
  val LogPattern = """^(\S+) .*? ".*?" (\d{3}).*""".r

  def main(args: Array[String]): Unit = {
    val logPath = os.Path("/workspace/access.log")
    val outputPath = os.Path("/workspace/report.json")

    if (!os.exists(logPath)) {
      println(s"Error: Log file not found at $logPath")
      sys.exit(1)
    }

    // Read all non-empty log lines
    val lines = os.read.lines(logPath).filter(_.trim.nonEmpty)
    val totalRequests = lines.size

    // Parse records into tuples of (IP, Status)
    val parsedRecords = lines.flatMap {
      case LogPattern(ip, status) => Some((ip, status))
      case _                      => None
    }

    // Process structural analytics using functional collections
    val uniqueIpsCount = parsedRecords.map(_._1).distinct.size
    val statusCodes = parsedRecords
      .map(_._2)
      .groupBy(identity)
      .view
      .mapValues(_.size)
      .toMap

    // Construct the structured output report
    val report = ujson.Obj(
      "total_requests" -> ujson.Num(totalRequests),
      "status_codes" -> ujson.Obj.from(statusCodes.map { case (k, v) => k -> ujson.Num(v) }),
      "unique_ips_count" -> ujson.Num(uniqueIpsCount)
    )

    // Write the formatted output report to disk
    os.write.over(outputPath, ujson.write(report, indent = 2))
  }
}

LogReport.main(Array.empty)
