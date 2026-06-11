# The following variables contains the files used by the different stages of the build process.
set(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemble)
set_source_files_properties(${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemble} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemble})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/protected_io.S")
set_source_files_properties(${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_compile
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/main.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/clock.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/config_bits.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/interrupt.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/pins.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/system.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/timer/src/rtc.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/example/touch_example.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/touch.c")
set_source_files_properties(${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_compile} PROPERTIES LANGUAGE C)
set(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_link
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/qtm_acq_avr32la_0x0059.X.a"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/qtm_freq_hop_auto_avr32la_0x0004.X.a"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/qtm_touch_key_avr32la_0x0002.X.a")
set(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_objcopy_avr)
set(AVR32LA32_LowPower_default_image_name "default.elf")
set(AVR32LA32_LowPower_default_image_base_name "default")

# The output directory of the final image.
set(AVR32LA32_LowPower_default_output_dir "${CMAKE_CURRENT_SOURCE_DIR}/../../../out/AVR32LA32_LowPower")

# The full path to the final image.
set(AVR32LA32_LowPower_default_full_path_to_image ${AVR32LA32_LowPower_default_output_dir}/${AVR32LA32_LowPower_default_image_name})

# Potential output file extensions
set(output_extensions
    .hex
    .hxl
    .mum
    .o
    .sdb
    .sym
    .cmf)
list(TRANSFORM output_extensions PREPEND "${AVR32LA32_LowPower_default_output_dir}/${AVR32LA32_LowPower_default_image_base_name}")
