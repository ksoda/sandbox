//> using scala "3.3.1"
//> using lib "dev.zio::zio:2.0.21"

import zio.ZIOAppDefault
import zio.Console

object Main extends ZIOAppDefault:
  def run =
    Console.printLine("Hello, World!")
