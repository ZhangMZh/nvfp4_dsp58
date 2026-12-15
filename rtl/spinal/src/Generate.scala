// SPDX-License-Identifier: MIT
package dsp58

import dsp58.nvfp4_block16.{Nvfp4Block16Axis, Nvfp4Block16Fifo}
import dsp58.w1a16_binary_g256.{W1A16BinaryG256Axis, W1A16BinaryG256Fifo}
import dsp58.w1p58a16_bitnet.{W1P58A16BitnetAxis, W1P58A16BitnetFifo}
import dsp58.w2a16_gptq_g128.{W2A16GptqG128Axis, W2A16GptqG128Fifo}
import dsp58.w3a16_gptq_g128.{W3A16GptqG128Axis, W3A16GptqG128Fifo}
import spinal.core._
import java.nio.file.{Files, Paths}

object Generate {
    def main(args: Array[String]): Unit = {
        require(args.length >= 3 && args(1) == "--precision",
            "Usage: dsp58.Generate OUTPUT_DIRECTORY --precision <nvfp4_block16|w2a16_gptq_g128|w1p58a16_bitnet|w3a16_gptq_g128|w1a16_binary_g256> [--internal-creg]")
        val output = Paths.get(args(0)).toAbsolutePath
        val slug = args(2).toLowerCase
        val extra = args.drop(3).toSet
        require(extra.subsetOf(Set("--internal-creg")),
            s"Unknown generator flags: ${(extra -- Set("--internal-creg")).mkString(", ")}")
        val internalCreg = extra.contains("--internal-creg")
        val cregSlugs = Set("w2a16_gptq_g128", "w1p58a16_bitnet", "w3a16_gptq_g128", "w1a16_binary_g256")
        require(!internalCreg || cregSlugs.contains(slug),
            s"--internal-creg is only valid for ${cregSlugs.toSeq.sorted.mkString(", ")}")

        Files.createDirectories(output)
        val config = SpinalConfig(
            targetDirectory = output.toString,
            oneFilePerComponent = true,
            headerWithDate = false,
            headerWithRepoHash = false,
            genLineComments = false,
            rtlHeader = "SPDX-License-Identifier: MIT\nGenerated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen."
        )

        slug match {
            case "nvfp4_block16" =>
                config.generateSystemVerilog(new Nvfp4Block16Axis)
                config.generateSystemVerilog(new Nvfp4Block16Fifo)
            case "w2a16_gptq_g128" =>
                config.generateSystemVerilog(new W2A16GptqG128Axis(fabricC = !internalCreg))
                config.generateSystemVerilog(new W2A16GptqG128Fifo(fabricC = !internalCreg))
            case "w1p58a16_bitnet" =>
                config.generateSystemVerilog(new W1P58A16BitnetAxis(fabricC = !internalCreg))
                config.generateSystemVerilog(new W1P58A16BitnetFifo(fabricC = !internalCreg))
            case "w3a16_gptq_g128" =>
                config.generateSystemVerilog(new W3A16GptqG128Axis(fabricC = !internalCreg))
                config.generateSystemVerilog(new W3A16GptqG128Fifo(fabricC = !internalCreg))
            case "w1a16_binary_g256" =>
                config.generateSystemVerilog(new W1A16BinaryG256Axis(fabricC = !internalCreg))
                config.generateSystemVerilog(new W1A16BinaryG256Fifo(fabricC = !internalCreg))
            case other =>
                throw new IllegalArgumentException(s"Unsupported precision slug: $other")
        }

        Seq(s"${slug}_core.sv", s"${slug}_axis.sv", s"${slug}_rtl.sv").foreach { name =>
            val path = output.resolve(name)
            val content = Files.readString(path)
            Files.writeString(path, content.linesIterator.map(_.stripTrailing).mkString("", "\n", "\n"))
        }
        println(s"Generation runtime: Java ${System.getProperty("java.version")}, Scala ${util.Properties.versionNumberString}")
        println(s"Generated precision=$slug internalCreg=$internalCreg")
        println("DSP58_GENERATION_PASS")
    }
}
