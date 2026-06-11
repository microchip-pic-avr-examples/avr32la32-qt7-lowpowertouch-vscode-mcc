include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(AVR32LA32_LowPower_default_library_list )

# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemble)
add_library(AVR32LA32_LowPower_default_default_XC8_assemble OBJECT ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemble})
    AVR32LA32_LowPower_default_default_XC8_assemble_rule(AVR32LA32_LowPower_default_default_XC8_assemble)
    list(APPEND AVR32LA32_LowPower_default_library_list "$<TARGET_OBJECTS:AVR32LA32_LowPower_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(AVR32LA32_LowPower_default_default_XC8_assemblePreprocess OBJECT ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess})
    AVR32LA32_LowPower_default_default_XC8_assemblePreprocess_rule(AVR32LA32_LowPower_default_default_XC8_assemblePreprocess)
    list(APPEND AVR32LA32_LowPower_default_library_list "$<TARGET_OBJECTS:AVR32LA32_LowPower_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_compile)
add_library(AVR32LA32_LowPower_default_default_XC8_compile OBJECT ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_compile})
    AVR32LA32_LowPower_default_default_XC8_compile_rule(AVR32LA32_LowPower_default_default_XC8_compile)
    list(APPEND AVR32LA32_LowPower_default_library_list "$<TARGET_OBJECTS:AVR32LA32_LowPower_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(AVR32LA32_LowPower_default_default_XC8_objcopy_avr OBJECT ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_objcopy_avr})
    AVR32LA32_LowPower_default_default_XC8_objcopy_avr_rule(AVR32LA32_LowPower_default_default_XC8_objcopy_avr)
    list(APPEND AVR32LA32_LowPower_default_library_list "$<TARGET_OBJECTS:AVR32LA32_LowPower_default_default_XC8_objcopy_avr>")

endif()


# Main target for this project
add_executable(AVR32LA32_LowPower_default_image_7NZLZgkR ${AVR32LA32_LowPower_default_library_list})

set_target_properties(AVR32LA32_LowPower_default_image_7NZLZgkR PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${AVR32LA32_LowPower_default_output_dir}")
target_link_libraries(AVR32LA32_LowPower_default_image_7NZLZgkR PRIVATE ${AVR32LA32_LowPower_default_default_XC8_FILE_TYPE_link})

#Add objcopy steps
AVR32LA32_LowPower_default_objcopy_avr_rule(AVR32LA32_LowPower_default_image_7NZLZgkR)
# Add the link options from the rule file.
AVR32LA32_LowPower_default_link_rule( AVR32LA32_LowPower_default_image_7NZLZgkR)


