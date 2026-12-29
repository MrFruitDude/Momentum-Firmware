#pragma once
#include "elf_file.h"
#include <m-dict.h>

#ifdef __cplusplus
extern "C" {
#endif

DICT_DEF2(AddressCache, int, M_DEFAULT_OPLIST, Elf32_Addr, M_DEFAULT_OPLIST) //-V1048

/**
 * Callable elf entry type
 */
typedef int32_t(entry_t)(void*);

typedef struct ELFSection ELFSection;
typedef struct ELFTrampolineBlock ELFTrampolineBlock;

struct ELFSection {
    void* data;
    Elf32_Word size;

    size_t rel_count;
    Elf32_Off rel_offset;
    ELFSection* fast_rel;

    uint16_t sec_idx;
};

DICT_DEF2(ELFSectionDict, const char*, M_CSTR_OPLIST, ELFSection, M_POD_OPLIST)

struct ELFFile {
    size_t sections_count;
    off_t section_table;
    off_t section_table_strings;

    size_t symbol_count;
    off_t symbol_table;
    off_t symbol_table_strings;
    off_t entry;
    ELFSectionDict_t sections;

    // Only while the sections are loaded
    AddressCache_t relocation_cache;
    AddressCache_t trampoline_cache;

    ELFTrampolineBlock* trampoline_blocks;

    File* fd;
    const ElfApiInterface* api_interface;
    ELFDebugLinkInfo debug_link_info;

    ELFSection* preinit_array;
    ELFSection* init_array;
    ELFSection* fini_array;

    bool init_array_called;

    // First section worth checking when looking for .fapassets and .fapmeta, 0 if not known
    uint16_t assets_search_start;
    uint16_t manifest_search_start;
};

#ifdef __cplusplus
}
#endif