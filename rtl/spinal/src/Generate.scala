// SPDX-License-Identifier: MIT
package nvfp4

import spinal.core._
import java.nio.file.{Files, Paths}

object Generate {
    def main(args: Array[String]): Unit = {
        require(args.length == 1 || (args.length == 2 && args(1) == "--block-scaling"),
            "Usage: nvfp4.Generate OUTPUT_DIRECTORY [--block-scaling]")
        val block_scaling = args.length == 2
        val family = if (block_scaling) "nvfp4_scaled_dot16" else "nvfp4_dot16"
        val output = Paths.get(args(0)).toAbsolutePath
        val config = SpinalConfig(
            targetDirectory = output.toString,
            oneFilePerComponent = true,
            headerWithDate = false,
            headerWithRepoHash = false,
            genLineComments = false,
            rtlHeader = "SPDX-License-Identifier: MIT\nGenerated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen."
        )
        // Elaborate only the selected mode; each family has distinct module/file names.
        config.generateSystemVerilog(new Dot16Axis(block_scaling))
        config.generateSystemVerilog(new Dot16Fifo(block_scaling))
        Seq(s"$family.sv", s"${family}_axis.sv", s"${family}_rtl.sv").foreach { name =>
            val path = output.resolve(name)
            val content = Files.readString(path)
            Files.writeString(path, content.linesIterator.map(_.stripTrailing).mkString("", "\n", "\n"))
        }
        println(s"Generation runtime: Java ${System.getProperty("java.version")}, Scala ${util.Properties.versionNumberString}")
        println("DOT16_GENERATION_PASS")
    }
}
