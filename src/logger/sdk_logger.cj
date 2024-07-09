/**
 * Copyright 2024 Primeton Information Technologies, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package logger

from std import io.{InputStream, OutputStream, ByteArrayStream, StringWriter}
from std import log.{SimpleLogger, LogLevel}
from std import log.{Logger, SimpleLogger, LogLevel}
from std import console.*

public class SdkLoggerFactory {
    public static var DEFAULT_LOG_LEVEL: LogLevel = LogLevel.INFO

    public static func getLogger(name: String, level!: LogLevel = DEFAULT_LOG_LEVEL): SdkLogger {
        let delegate = SimpleLogger("", level, Console.stdOut) // 把name设为 "" 为了方便日志输出的对齐, [CANGJIE]0.49.2上可以
        let logger: SdkLogger = DefaultSdkLogger(name, delegate)
        return logger
    }
}

public interface SdkLogger <: Logger {
    func trace(msg: String): Unit {
        log(LogLevel.TRACE, msg)
    }
    func debug(msg: String): Unit {
        log(LogLevel.DEBUG, msg)
    }
    func info(msg: String): Unit {
        log(LogLevel.INFO, msg)
    }
    func warn(msg: String): Unit {
        log(LogLevel.WARN, msg)
    }
    func error(msg: String): Unit {
        log(LogLevel.ERROR, msg)
    }
    func log(level: LogLevel, msg: String): Unit {
        log(level) {=> msg}
    }
    func isEnabled(level: LogLevel): Bool
    func log(level: LogLevel, ex: ?Exception, msg: ?() -> String): Unit
    func log(level: LogLevel, msg: () -> String): Unit {
        log(level, None, msg)
    }

    func isTraceEnabled(): Bool {
        return isEnabled(LogLevel.TRACE)
    }
    func trace(msg: () -> String): Unit {
        log(LogLevel.TRACE, None, msg)
    }
    func trace(ex: Exception): Unit {
        log(LogLevel.TRACE, ex, None)
    }
    func trace(ex: Exception, msg: ?() -> String): Unit {
        log(LogLevel.TRACE, ex, msg)
    }

    func isDebugEnabled(): Bool {
        return isEnabled(LogLevel.DEBUG)
    }
    func debug(msg: () -> String): Unit {
        log(LogLevel.DEBUG, None, msg)
    }
    func debug(ex: Exception): Unit {
        log(LogLevel.DEBUG, ex, None)
    }
    func debug(ex: Exception, msg: ?() -> String): Unit {
        log(LogLevel.DEBUG, ex, msg)
    }

    func isInfoEnabled(): Bool {
        return isEnabled(LogLevel.INFO)
    }
    func info(msg: () -> String): Unit {
        log(LogLevel.INFO, None, msg)
    }
    func info(ex: Exception): Unit {
        log(LogLevel.INFO, ex, None)
    }
    func info(ex: Exception, msg: ?() -> String): Unit {
        log(LogLevel.DEBUG, ex, msg)
    }

    func isWarnEnabled(): Bool {
        return isEnabled(LogLevel.WARN)
    }
    func warn(msg: () -> String): Unit {
        log(LogLevel.WARN, None, msg)
    }
    func warn(ex: Exception): Unit {
        log(LogLevel.WARN, ex, None)
    }
    func warn(ex: Exception, msg: ?() -> String): Unit {
        log(LogLevel.WARN, ex, msg)
    }

    func isErrorEnabled(): Bool {
        return isEnabled(LogLevel.ERROR)
    }
    func error(msg: () -> String): Unit {
        log(LogLevel.ERROR, None, msg)
    }
    func error(ex: Exception): Unit {
        log(LogLevel.ERROR, ex, None)
    }
    func error(ex: Exception, msg: ?() -> String): Unit {
        log(LogLevel.ERROR, ex, msg)
    }
}

class DefaultSdkLogger <: SdkLogger {
    public static let LINE_SEPARATOR = {
        =>
        let bas = ByteArrayStream(2)
        let sw = StringWriter(bas)
        sw.writeln()
        sw.flush()
        return String.fromUtf8(bas.bytes())
    }()

    private let name: String
    private let delegate: SimpleLogger

    public init(name: String, delegate: SimpleLogger) {
        this.name = name
        this.delegate = delegate
    }

    // --- 标准库 Logger 接口
    public mut prop level: LogLevel {
        get() {
            delegate.level
        }
        set(v) {
            delegate.level = v
        }
    }

    public func setOutput(output: OutputStream): Unit {
        delegate.setOutput(output)
    }
    public func isEnabled(level: LogLevel): Bool {
        return this.delegate.level >= level
    }

    public func log(level: LogLevel, ex: ?Exception, msg: ?() -> String): Unit {
        if (!isEnabled(level)) {
            return
        }
        var msgStr = match (msg) {
            case None => ""
            case Some(fn) => fn()
        }
        if (let Some(ex) <- ex) {
            msgStr += LINE_SEPARATOR + exceptionToString(ex)
        }
        delegate.log(level, "[${name}] " + msgStr)
    }

    public static func exceptionToString(ex: Exception): String {
        var sb = StringBuilder()
        sb.append(ex.toString())
        sb.append(LINE_SEPARATOR)
        let stacks = ex.getStackTrace()
        for (i in 0..stacks.size) {
            let stack = stacks[i]
            sb.append("\t at ${stack.declaringClass} ${stack.methodName} (${stack.fileName}:${stack.lineNumber})")
            sb.append(LINE_SEPARATOR)
        }
        return sb.toString()
    }
}
