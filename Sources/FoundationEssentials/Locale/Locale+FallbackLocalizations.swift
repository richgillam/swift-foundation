//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

/// Identifiers whose normalized form for localization matching differs from `Locale(identifier:).identifier`: the legacy language names (lowercase), the Chinese identifiers that get back the script `Locale` removes, and the CLDR language aliases that `Locale` doesn't map. The other keys are in `Locale`'s canonical form, with `_` delimiters.
// TODO: Make the lookups in these tables faster. A `Dictionary` hashes the identifier on every step of the parent chain. `_ListFormatData` in `_FoundationInternationalizationData` does a binary search over a pooled UTF-8 table, which avoids the hashing and the allocation.
// TODO: Move the CLDR language aliases at the end of this table into the `Locale` canonicalizer, or at least discuss doing so. They come from the `<languageAlias>` elements in CLDR's `common/supplemental/supplementalMetadata.xml`. ICU's `cldr-to-icu` converts them to the `alias/language` table in `data/misc/metadata.txt`, which `ualoc_normalize` reads. The canonicalizer doesn't map them (for example `mo` to `ro`, `sh` to `sr_Latn`, `prs` to `fa_AF`). This table has only the single-subtag aliases it doesn't already handle. The grandfathered and variant aliases, such as `i_klingon` to `tlh`, are not here.
private let localizationAliases: [String: String] = [
    "arabic": "ar",
    "chinese": "zh_Hans",
    "danish": "da",
    "dutch": "nl",
    "english": "en",
    "finnish": "fi",
    "french": "fr",
    "german": "de",
    "italian": "it",
    "japanese": "ja",
    "korean": "ko",
    "no_NO": "nb_NO",
    "norwegian": "nb",
    "polish": "pl",
    "portuguese": "pt",
    "russian": "ru",
    "spanish": "es",
    "swedish": "sv",
    "thai": "th",
    "turkish": "tr",
    "yue_CN": "yue_Hans_CN",
    "yue_HK": "yue_Hant_HK",
    "zh_CN": "zh_Hans_CN",
    "zh_HK": "zh_Hant_HK",
    "zh_MO": "zh_Hant_MO",
    "zh_SG": "zh_Hans_SG",
    "zh_TW": "zh_Hant_TW",

    // CLDR language aliases
    "aam": "aas",
    "adp": "dz",
    "agp": "apf",
    "ais": "ami",
    "ajp": "apc",
    "ajt": "aeb",
    "asd": "snz",
    "aue": "ktz",
    "ayx": "nun",
    "baz": "nvo",
    "bgm": "bcg",
    "bh": "bho",
    "bhk": "fbl",
    "bic": "bir",
    "bih": "bho",
    "bjd": "drl",
    "bjq": "bzc",
    "bkb": "ebk",
    "blg": "iba",
    "btb": "beb",
    "ccq": "rki",
    "cjr": "mom",
    "cka": "cmr",
    "cls": "sa",
    "cmk": "xch",
    "cnr": "sr_ME",
    "coy": "pij",
    "cqu": "quh",
    "daf": "dnj",
    "dap": "njz",
    "dek": "sqm",
    "dit": "dif",
    "djl": "dze",
    "dkl": "aqd",
    "drh": "mn",
    "drr": "kzk",
    "drw": "fa_AF",
    "dud": "uth",
    "duj": "dwu",
    "dwl": "dbt",
    "elp": "amq",
    "gav": "dev",
    "gbc": "wny",
    "gfx": "vaj",
    "ggn": "gvr",
    "ggo": "esg",
    "ggr": "gtu",
    "gio": "aou",
    "gli": "kzk",
    "gom": "kok",
    "gti": "nyc",
    "guv": "duz",
    "hrr": "jal",
    "ibi": "opa",
    "ill": "ilm",
    "ilw": "gal",
    "izi": "eza",
    "jar": "jgk",
    "jeg": "oyb",
    "kdv": "zkd",
    "kgc": "tdf",
    "kgd": "ncq",
    "kgh": "kml",
    "kgm": "plu",
    "koj": "kwv",
    "kpp": "jkm",
    "krm": "bmf",
    "ktr": "dtp",
    "kvs": "gdj",
    "kwq": "yam",
    "kxe": "tvd",
    "kxl": "kru",
    "kzh": "dgl",
    "kzj": "dtp",
    "kzt": "dtp",
    "lak": "ksp",
    "leg": "enl",
    "lii": "raq",
    "llo": "ngt",
    "lmm": "rmx",
    "mah": "mh",
    "mao": "mi",
    "meg": "cir",
    "mgx": "jbk",
    "mnt": "wnn",
    "mo": "ro",
    "mof": "xnt",
    "mol": "ro",
    "mrd": "mgp",
    "mri": "mi",
    "mst": "mry",
    "mwd": "dmw",
    "mwj": "vaj",
    "myd": "aog",
    "myt": "mry",
    "nad": "xny",
    "nbf": "nru",
    "nbx": "gll",
    "ncp": "kdz",
    "nln": "azd",
    "nlr": "nrk",
    "nns": "nbr",
    "nnx": "ngv",
    "nom": "cbr",
    "noo": "dtd",
    "nor": "no",
    "npi": "ne",
    "nte": "eko",
    "nts": "pij",
    "nxu": "bpp",
    "ory": "or",
    "oun": "vaj",
    "pat": "kxr",
    "pcr": "adx",
    "pmc": "huw",
    "pmk": "crr",
    "pmu": "phr",
    "ppa": "bfy",
    "ppr": "lcq",
    "prp": "gu",
    "prs": "fa_AF",
    "pry": "prt",
    "puz": "pub",
    "quz": "qu",
    "rmr": "emx",
    "sap": "aqt",
    "sca": "hle",
    "sgl": "isk",
    "sh": "sr_Latn",
    "shl": "mrh",
    "skk": "oyb",
    "smd": "kmb",
    "snb": "iba",
    "sul": "sgd",
    "sum": "ulw",
    "swc": "sw_CD",
    "szd": "umi",
    "tdu": "dtp",
    "tgg": "bjp",
    "thc": "tpo",
    "thw": "ola",
    "thx": "oyb",
    "tid": "itd",
    "tie": "ras",
    "tkk": "twm",
    "tlw": "weo",
    "tmk": "tdg",
    "tmp": "tyj",
    "tne": "kak",
    "tnf": "fa_AF",
    "tpw": "tpn",
    "tsf": "taj",
    "unp": "wro",
    "uok": "ema",
    "wgw": "wgb",
    "wit": "nol",
    "wiw": "nwo",
    "xba": "cax",
    "xia": "acn",
    "xkh": "waw",
    "xrq": "dmw",
    "xsj": "suj",
    "xss": "zko",
    "ybd": "rki",
    "yen": "ynq",
    "yiy": "yrm",
    "yma": "lrr",
    "ymt": "mtm",
    "yol": "enm",
    "yos": "zom",
    "yuu": "yug",
    "zir": "scv",
    "zkb": "kjh",
]

/// The parent of an identifier when `ualoc_localizationsToUse` doesn't get it by removing the last subtag. A parent of `root` ends the chain.
// TODO: Make the lookups in this table faster. A `Dictionary` hashes the identifier on every step of the parent chain. `_ListFormatData` in `_FoundationInternationalizationData` does a binary search over a pooled UTF-8 table, which avoids the hashing and the allocation.
private let localizationParents: [String: String] = [
    "ars": "ar",
    "en_150": "en_GB",
    "en_AG": "en_GB",
    "en_AI": "en_GB",
    "en_AU": "en_GB",
    "en_BB": "en_GB",
    "en_BD": "en_GB",
    "en_BM": "en_GB",
    "en_BN": "en_GB",
    "en_BS": "en_GB",
    "en_BW": "en_GB",
    "en_BZ": "en_GB",
    "en_CC": "en_AU",
    "en_CK": "en_AU",
    "en_CX": "en_AU",
    "en_CY": "en_150",
    "en_DG": "en_GB",
    "en_DM": "en_GB",
    "en_FJ": "en_GB",
    "en_FK": "en_GB",
    "en_GB": "en_001",
    "en_GD": "en_GB",
    "en_GG": "en_GB",
    "en_GH": "en_GB",
    "en_GI": "en_GB",
    "en_GM": "en_GB",
    "en_GY": "en_GB",
    "en_HK": "en_GB",
    "en_IE": "en_GB",
    "en_IM": "en_GB",
    "en_IN": "en_GB",
    "en_IO": "en_GB",
    "en_JE": "en_GB",
    "en_JM": "en_GB",
    "en_KE": "en_GB",
    "en_KI": "en_GB",
    "en_KN": "en_GB",
    "en_KY": "en_GB",
    "en_LC": "en_GB",
    "en_LK": "en_GB",
    "en_LS": "en_GB",
    "en_MO": "en_GB",
    "en_MS": "en_GB",
    "en_MT": "en_GB",
    "en_MU": "en_GB",
    "en_MV": "en_GB",
    "en_MW": "en_GB",
    "en_MY": "en_GB",
    "en_NA": "en_GB",
    "en_NF": "en_AU",
    "en_NG": "en_GB",
    "en_NR": "en_AU",
    "en_NU": "en_AU",
    "en_NZ": "en_AU",
    "en_PG": "en_AU",
    "en_PK": "en_GB",
    "en_PN": "en_GB",
    "en_SB": "en_GB",
    "en_SC": "en_GB",
    "en_SD": "en_GB",
    "en_SG": "en_GB",
    "en_SH": "en_GB",
    "en_SL": "en_GB",
    "en_SS": "en_GB",
    "en_SZ": "en_GB",
    "en_TC": "en_GB",
    "en_TO": "en_GB",
    "en_TT": "en_GB",
    "en_TV": "en_GB",
    "en_TZ": "en_GB",
    "en_UG": "en_GB",
    "en_VC": "en_GB",
    "en_VG": "en_GB",
    "en_VU": "en_GB",
    "en_WS": "en_AU",
    "en_ZA": "en_GB",
    "en_ZM": "en_GB",
    "en_ZW": "en_GB",
    "es_MX": "es_419",
    "wuu": "wuu_Hans",
    "wuu_Hans": "zh_Hans",
    "wuu_Hant": "zh_Hant",
    "yue": "yue_Hant",
    "yue_HK": "zh_Hant_HK",
    "yue_Hans": "zh_Hans",
    "yue_Hant": "yue_HK",
    "zh_HK": "zh_Hant",
    "zh_Hant": "zh_TW",
    "zh_Hant_HK": "zh_HK",
    "zh_TW": "root",
]

/// The parent of an identifier according to CLDR: the `<parentLocale>` elements of the `<parentLocales>` element without a `component` attribute in CLDR's `supplementalData.xml`, listed by child. `ualoc_localizationsToUse` uses these after `localizationParents` and before removing the last subtag. A parent of `root` ends the chain.
// TODO: Move this table out of this file once it is cleaned up and its lookup is faster. It is not specific to localization matching.
// TODO: Consolidate this table with the redirects in `_ListFormatData` (`_FoundationInternationalizationData`). They come from the same `<parentLocales>` element, and the list format ones also include locale aliases and script fallbacks.
// TODO: Make the lookups in this table faster. A `Dictionary` hashes the identifier on every step of the parent chain. `_ListFormatData` in `_FoundationInternationalizationData` does a binary search over a pooled UTF-8 table, which avoids the hashing and the allocation.
private let cldrParentLocales: [String: String] = [
    // Parent: root
    "az_Arab": "root",
    "az_Cyrl": "root",
    "bal_Latn": "root",
    "blt_Latn": "root",
    "bm_Nkoo": "root",
    "bs_Cyrl": "root",
    "byn_Latn": "root",
    "cu_Glag": "root",
    "dje_Arab": "root",
    "dyo_Arab": "root",
    "en_Dsrt": "root",
    "en_Shaw": "root",
    "ff_Adlm": "root",
    "ff_Arab": "root",
    "ha_Arab": "root",
    "iu_Latn": "root",
    "kaa_Latn": "root",
    "kk_Arab": "root",
    "kok_Latn": "root",
    "ks_Deva": "root",
    "ku_Arab": "root",
    "kxv_Deva": "root",
    "kxv_Orya": "root",
    "kxv_Telu": "root",
    "ky_Arab": "root",
    "ky_Latn": "root",
    "ml_Arab": "root",
    "mn_Mong": "root",
    "mni_Mtei": "root",
    "ms_Arab": "root",
    "pa_Arab": "root",
    "sat_Deva": "root",
    "sd_Deva": "root",
    "sd_Khoj": "root",
    "sd_Sind": "root",
    "shi_Latn": "root",
    "so_Arab": "root",
    "sr_Latn": "root",
    "sw_Arab": "root",
    "suz_Sunu": "root",
    "tg_Arab": "root",
    "ug_Cyrl": "root",
    "uz_Arab": "root",
    "uz_Cyrl": "root",
    "vai_Latn": "root",
    "wo_Arab": "root",
    "yo_Arab": "root",
    "yue_Hans": "root",
    "zh_Hant": "root",
    "ar_Latn": "root",
    "as_Latn": "root",
    "bn_Latn": "root",
    "el_Latn": "root",
    "gu_Latn": "root",
    "he_Latn": "root",
    "ja_Latn": "root",
    "kn_Latn": "root",
    "ml_Latn": "root",
    "mr_Latn": "root",
    "or_Latn": "root",
    "pa_Latn": "root",
    "ru_Latn": "root",
    "sa_Latn": "root",
    "ta_Latn": "root",
    "te_Latn": "root",
    "ur_Latn": "root",
    "yi_Latn": "root",
    "zh_Latn": "root",
    "ber_Latn": "root",
    "rej_Rjng": "root",
    // Parent: en_001
    "en_150": "en_001",
    "en_AF": "en_001",
    "en_AG": "en_001",
    "en_AI": "en_001",
    "en_AM": "en_001",
    "en_AO": "en_001",
    "en_AR": "en_001",
    "en_AU": "en_001",
    "en_AW": "en_001",
    "en_AX": "en_001",
    "en_AZ": "en_001",
    "en_BB": "en_001",
    "en_BD": "en_001",
    "en_BF": "en_001",
    "en_BH": "en_001",
    "en_BJ": "en_001",
    "en_BL": "en_001",
    "en_BM": "en_001",
    "en_BN": "en_001",
    "en_BO": "en_001",
    "en_BQ": "en_001",
    "en_BR": "en_001",
    "en_BS": "en_001",
    "en_BW": "en_001",
    "en_BZ": "en_001",
    "en_CC": "en_001",
    "en_CD": "en_001",
    "en_CF": "en_001",
    "en_CG": "en_001",
    "en_CI": "en_001",
    "en_CK": "en_001",
    "en_CM": "en_001",
    "en_CR": "en_001",
    "en_CU": "en_001",
    "en_CV": "en_001",
    "en_CX": "en_001",
    "en_CY": "en_001",
    "en_DG": "en_001",
    "en_DM": "en_001",
    "en_DO": "en_001",
    "en_DZ": "en_001",
    "en_EC": "en_001",
    "en_EG": "en_001",
    "en_EH": "en_001",
    "en_ER": "en_001",
    "en_ET": "en_001",
    "en_FJ": "en_001",
    "en_FK": "en_001",
    "en_FM": "en_001",
    "en_GA": "en_001",
    "en_GB": "en_001",
    "en_GD": "en_001",
    "en_GF": "en_001",
    "en_GG": "en_001",
    "en_GH": "en_001",
    "en_GI": "en_001",
    "en_GM": "en_001",
    "en_GN": "en_001",
    "en_GP": "en_001",
    "en_GQ": "en_001",
    "en_GS": "en_001",
    "en_GT": "en_001",
    "en_GY": "en_001",
    "en_HK": "en_001",
    "en_HN": "en_001",
    "en_HT": "en_001",
    "en_IC": "en_001",
    "en_ID": "en_001",
    "en_IE": "en_001",
    "en_IL": "en_001",
    "en_IM": "en_001",
    "en_IN": "en_001",
    "en_IO": "en_001",
    "en_IQ": "en_001",
    "en_JE": "en_001",
    "en_JM": "en_001",
    "en_JO": "en_001",
    "en_KE": "en_001",
    "en_KG": "en_001",
    "en_KH": "en_001",
    "en_KI": "en_001",
    "en_KM": "en_001",
    "en_KN": "en_001",
    "en_KW": "en_001",
    "en_KY": "en_001",
    "en_KZ": "en_001",
    "en_LA": "en_001",
    "en_LB": "en_001",
    "en_LC": "en_001",
    "en_LK": "en_001",
    "en_LR": "en_001",
    "en_LS": "en_001",
    "en_LY": "en_001",
    "en_MA": "en_001",
    "en_MF": "en_001",
    "en_MG": "en_001",
    "en_ML": "en_001",
    "en_MM": "en_001",
    "en_MN": "en_001",
    "en_MO": "en_001",
    "en_MQ": "en_001",
    "en_MR": "en_001",
    "en_MS": "en_001",
    "en_MT": "en_001",
    "en_MU": "en_001",
    "en_MV": "en_001",
    "en_MW": "en_001",
    "en_MY": "en_001",
    "en_MZ": "en_001",
    "en_NA": "en_001",
    "en_NC": "en_001",
    "en_NE": "en_001",
    "en_NF": "en_001",
    "en_NG": "en_001",
    "en_NI": "en_001",
    "en_NP": "en_001",
    "en_NR": "en_001",
    "en_NU": "en_001",
    "en_NZ": "en_001",
    "en_OM": "en_001",
    "en_PE": "en_001",
    "en_PF": "en_001",
    "en_PG": "en_001",
    "en_PK": "en_001",
    "en_PM": "en_001",
    "en_PN": "en_001",
    "en_PS": "en_001",
    "en_PW": "en_001",
    "en_QA": "en_001",
    "en_RE": "en_001",
    "en_RW": "en_001",
    "en_SB": "en_001",
    "en_SC": "en_001",
    "en_SD": "en_001",
    "en_SG": "en_001",
    "en_SH": "en_001",
    "en_SJ": "en_001",
    "en_SL": "en_001",
    "en_SM": "en_001",
    "en_SN": "en_001",
    "en_SO": "en_001",
    "en_SS": "en_001",
    "en_ST": "en_001",
    "en_SV": "en_001",
    "en_SX": "en_001",
    "en_SY": "en_001",
    "en_SZ": "en_001",
    "en_TC": "en_001",
    "en_TD": "en_001",
    "en_TF": "en_001",
    "en_TG": "en_001",
    "en_TH": "en_001",
    "en_TJ": "en_001",
    "en_TK": "en_001",
    "en_TL": "en_001",
    "en_TM": "en_001",
    "en_TN": "en_001",
    "en_TO": "en_001",
    "en_TT": "en_001",
    "en_TV": "en_001",
    "en_TZ": "en_001",
    "en_UG": "en_001",
    "en_UY": "en_001",
    "en_UZ": "en_001",
    "en_VC": "en_001",
    "en_VE": "en_001",
    "en_VG": "en_001",
    "en_VN": "en_001",
    "en_VU": "en_001",
    "en_WF": "en_001",
    "en_WS": "en_001",
    "en_YE": "en_001",
    "en_YT": "en_001",
    "en_ZA": "en_001",
    "en_ZM": "en_001",
    "en_ZW": "en_001",
    // Parent: en_150
    "en_AD": "en_150",
    "en_AL": "en_150",
    "en_AT": "en_150",
    "en_BA": "en_150",
    "en_BE": "en_150",
    "en_BG": "en_150",
    "en_BY": "en_150",
    "en_CH": "en_150",
    "en_CZ": "en_150",
    "en_DE": "en_150",
    "en_DK": "en_150",
    "en_EE": "en_150",
    "en_ES": "en_150",
    "en_FI": "en_150",
    "en_FO": "en_150",
    "en_FR": "en_150",
    "en_GE": "en_150",
    "en_GL": "en_150",
    "en_GR": "en_150",
    "en_HR": "en_150",
    "en_HU": "en_150",
    "en_IS": "en_150",
    "en_IT": "en_150",
    "en_LI": "en_150",
    "en_LT": "en_150",
    "en_LU": "en_150",
    "en_LV": "en_150",
    "en_MC": "en_150",
    "en_MD": "en_150",
    "en_ME": "en_150",
    "en_MK": "en_150",
    "en_NL": "en_150",
    "en_NO": "en_150",
    "en_PL": "en_150",
    "en_PT": "en_150",
    "en_RO": "en_150",
    "en_RS": "en_150",
    "en_RU": "en_150",
    "en_SE": "en_150",
    "en_SI": "en_150",
    "en_SK": "en_150",
    "en_UA": "en_150",
    "en_VA": "en_150",
    // Parent: en_IN
    "hi_Latn": "en_IN",
    // Parent: es_419
    "es_AG": "es_419",
    "es_AI": "es_419",
    "es_AR": "es_419",
    "es_AW": "es_419",
    "es_BB": "es_419",
    "es_BL": "es_419",
    "es_BM": "es_419",
    "es_BO": "es_419",
    "es_BQ": "es_419",
    "es_BR": "es_419",
    "es_BS": "es_419",
    "es_BZ": "es_419",
    "es_CA": "es_419",
    "es_CL": "es_419",
    "es_CO": "es_419",
    "es_CR": "es_419",
    "es_CU": "es_419",
    "es_CW": "es_419",
    "es_DM": "es_419",
    "es_DO": "es_419",
    "es_EC": "es_419",
    "es_FK": "es_419",
    "es_GD": "es_419",
    "es_GF": "es_419",
    "es_GL": "es_419",
    "es_GP": "es_419",
    "es_GT": "es_419",
    "es_GY": "es_419",
    "es_HN": "es_419",
    "es_HT": "es_419",
    "es_JP": "es_419",
    "es_KN": "es_419",
    "es_KY": "es_419",
    "es_LC": "es_419",
    "es_MF": "es_419",
    "es_MQ": "es_419",
    "es_MS": "es_419",
    "es_MX": "es_419",
    "es_NI": "es_419",
    "es_PA": "es_419",
    "es_PE": "es_419",
    "es_PM": "es_419",
    "es_PR": "es_419",
    "es_PY": "es_419",
    "es_SR": "es_419",
    "es_SV": "es_419",
    "es_SX": "es_419",
    "es_TC": "es_419",
    "es_TT": "es_419",
    "es_US": "es_419",
    "es_UY": "es_419",
    "es_VC": "es_419",
    "es_VE": "es_419",
    "es_VG": "es_419",
    "es_VI": "es_419",
    // Parent: no
    "nb": "no",
    "nn": "no",
    "no_NO": "no",
    // Parent: pt_PT
    "pt_AO": "pt_PT",
    "pt_CH": "pt_PT",
    "pt_CV": "pt_PT",
    "pt_FR": "pt_PT",
    "pt_GQ": "pt_PT",
    "pt_GW": "pt_PT",
    "pt_LU": "pt_PT",
    "pt_MO": "pt_PT",
    "pt_MZ": "pt_PT",
    "pt_ST": "pt_PT",
    "pt_TL": "pt_PT",
    // Parent: zh_Hant_HK
    "zh_Hant_MO": "zh_Hant_HK",
]

/// The default region of a language, such as `BR` for `pt`, or `nil` if it isn't known.
// TODO: TEMPORARY. This is a stand-in for ICU's likely-subtags data (`uloc_addLikelySubtags` and `uloc_minimizeSubtags`), which `ualoc_localizationsToUse` uses to find the default region of a language. It has the default regions only of the languages that appear in the unit tests, so it is wrong for every other language. Replace it with the Swift port of the likely-subtags code, once that is in the repo. The port will also replace `temporaryDefaultRegions`, and should replace `hasNonDefaultCountry(_:)` in `fallbackLocalizations(forAvailableLocalizations:preferredLocalizations:)`, which approximates `uloc_minimizeSubtags` with this function.
private func defaultRegion(forLanguage language: Substring) -> String? {
    temporaryDefaultRegions[String(language)]
}

/// The default regions of the languages in the unit tests, from the `<likelySubtag>` elements in CLDR's `common/supplemental/likelySubtags.xml`. See `defaultRegion(forLanguage:)`.
private let temporaryDefaultRegions: [String: String] = [
    "ar": "EG",
    "ars": "SA",
    "bg": "BG",
    "bn": "BD",
    "bo": "CN",
    "ca": "ES",
    "chr": "US",
    "cs": "CZ",
    "cy": "GB",
    "da": "DK",
    "de": "DE",
    "el": "GR",
    "en": "US",
    "es": "ES",
    "eu": "ES",
    "fa": "IR",
    "fi": "FI",
    "fil": "PH",
    "fr": "FR",
    "gez": "ET",
    "gu": "IN",
    "haw": "US",
    "he": "IL",
    "hi": "IN",
    "hr": "HR",
    "hu": "HU",
    "hy": "AM",
    "id": "ID",
    "it": "IT",
    "iu": "CA",
    "ja": "JP",
    "ka": "GE",
    "kk": "KZ",
    "km": "KH",
    "kn": "IN",
    "ko": "KR",
    "lo": "LA",
    "mi": "NZ",
    "ml": "IN",
    "ms": "MY",
    "my": "MM",
    "nb": "NO",
    "nl": "NL",
    "nn": "NO",
    "no": "NO",
    "or": "IN",
    "pa": "IN",
    "pl": "PL",
    "pt": "BR",
    "ro": "RO",
    "ru": "RU",
    "si": "LK",
    "sk": "SK",
    "sl": "SI",
    "sr": "RS",
    "sv": "SE",
    "ta": "IN",
    "te": "IN",
    "th": "TH",
    "tr": "TR",
    "uk": "UA",
    "unk": "BR",
    "ur": "PK",
    "vi": "VN",
    "wuu": "CN",
    "yi": "UA",
    "yue": "HK",
    "zh": "CN",
]

extension Locale {
    // TODO: Consolidate this with `localeIdentifierForCanonicalizedLocalizations(_:preferredLanguages:preferredLocaleID:)`, which currently gets the same matching from `Bundle.preferredLocalizations(from:forPreferences:)`.
    // TODO: Make this `internal` once `Bundle.preferredLocalizations(from:forPreferences:)` calls it. It is `public` for now so the benchmarks, which can't use `@testable`, can call it.
    // Given a list of localizations (e.g., provided as argument to API, or present as .lproj directories), return an  array of localizations in preferred order. Returns `nil` if nothing is found.
    public static func fallbackLocalizations(forAvailableLocalizations availableLocalizations: [String], preferredLocalizations: [String]) -> [String]? {
//#if targetEnvironment(exclaveKit)
//        return nil
//#else
//        /*
//         func ualoc_localizationsToUse(
//         _ preferredLanguages: UnsafePointer<UnsafePointer<CChar>?>!,
//         _ preferredLanguagesCount: Int32,
//         _ availableLocalizations: UnsafePointer<UnsafePointer<CChar>?>!,
//         _ availableLocalizationsCount: Int32,
//         _ localizationsToUse: UnsafeMutablePointer<UnsafePointer<CChar>?>!,
//         _ localizationsToUseCapacity: Int32,
//         _ status: UnsafeMutablePointer<UErrorCode>!
//         ) -> Int32
//         */
//        guard preferredLocalizations.count < Int32.max else { return nil }
//        guard availableLocalizations.count < Int32.max else { return nil }
//
//        var preferredLocalizationsPointerPlaces = [Int]()
//        var preferredLanguagesBuffer = Data(capacity: availableLocalizations.count * Int(ULOC_FULLNAME_CAPACITY))
//        for language in preferredLocalizations {
//            preferredLocalizationsPointerPlaces.append(preferredLanguagesBuffer.count)
//            preferredLanguagesBuffer.append(contentsOf: language.utf8)
//            preferredLanguagesBuffer.append(contentsOf: CollectionOfOne(0)) // Null-terminate
//        }
//
//        if preferredLanguagesBuffer.count > (Int32(preferredLocalizations.count) * ULOC_FULLNAME_CAPACITY) {
//            return nil
//        }
//
//        var availableLocalizationsPointerPlaces = [Int]()
//        var availableLocalizationsBuffer = UniqueArray<UInt8>()
//        for language in availableLocalizations {
//            availableLocalizationsPointerPlaces.append(availableLocalizationsBuffer.count)
//            availableLocalizationsBuffer.append(copying: language.utf8)
//            availableLocalizationsBuffer.append(copying: CollectionOfOne(0)) // Null-terminate
//        }
//
//        if availableLocalizationsBuffer.count > (Int32(availableLocalizations.count) * ULOC_FULLNAME_CAPACITY) {
//            return nil
//        }
//
//        var results: [String]?
//        withUnsafeTemporaryAllocation(of: UnsafePointer<CChar>?.self, capacity: 512) { outputBuffer in
//            preferredLanguagesBuffer.withUnsafeBytes { preferredRaw in
//                preferredRaw.withMemoryRebound(to: CChar.self) { preferredTyped in
//                    var preferredLanguagesPointers: [UnsafePointer<CChar>?] = preferredLocalizationsPointerPlaces.map {
//                        preferredTyped.baseAddress!.advanced(by: $0)
//                    }
//                    preferredLanguagesPointers.append(UnsafePointer<CChar>(bitPattern: 0))
//
//
//                    availableLocalizationsBuffer.span.withUnsafeBytes { availableRaw in
//                        availableRaw.withMemoryRebound(to: CChar.self) { availableTyped in
//                            var availableLanguagesPointers: [UnsafePointer<CChar>?] = availableLocalizationsPointerPlaces.map {
//                                availableTyped.baseAddress!.advanced(by: $0)
//                            }
//                            availableLanguagesPointers.append(UnsafePointer<CChar>(bitPattern: 0))
//
//
//                            // We can finally call ualoc_localizationsToUse
//
//
//                            var status: UErrorCode = U_ZERO_ERROR
//                            let numberOfResults = ualoc_localizationsToUse(
//                                preferredLanguagesPointers, Int32(preferredLocalizations.count),
//                                availableLanguagesPointers, Int32(availableLocalizations.count),
//                                outputBuffer.baseAddress, Int32(outputBuffer.count),
//                                &status)
//
//                            if status != U_ZERO_ERROR {
//                                return
//                            }
//
//                            // Build the result array here, because the pointer values given back to us are inside of our temporary allocation and are not valid beyond the end of the scope.
//                            results = []
//                            for i in 0..<numberOfResults {
//                                if let stringPointer = outputBuffer.baseAddress!.advanced(by: Int(i)).pointee {
//                                    results?.append(String(cString: stringPointer))
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//
//            outputBuffer.deinitialize()
//        }
//
//        // Don't return an empty array
//        guard let results, !results.isEmpty else {
//            return nil
//        }
//
//        return results
//#endif
        // TODO: `Locale(identifier:)` passes BCP 47 extensions through (`en-US-u-ca-islamic-civil` stays as is, and `pt-BR-u-nu-latn` becomes the malformed `pt-BR-u-nu` instead of `pt_BR@numbers=latn`), so the subtags of an extension get trimmed as if they were ancestors. Until it always produces `@key=value` keywords, this can't tell them apart.
        func parent(of identifier: String) -> String? {
            let parent: String
            if let mapped = localizationParents[identifier] ?? cldrParentLocales[identifier] {
                parent = mapped
            } else if let separator = identifier.lastIndex(of: "_") {
                parent = String(identifier[..<separator])
            } else {
                return nil
            }
            return parent == "root" ? nil : parent
        }

        /// The identifier followed by each of its ancestors, from most to least specific. For example, `zh_Hant_TW`, `zh_Hant`, `zh`. An ancestor's position in the sequence is how far it is from the identifier.
        func lineage(of identifier: String) -> some Sequence<String> {
            sequence(first: identifier, next: parent(of:))
        }

        /// The identifier without its keywords. Locales that differ only in their keywords match as if they were the same locale.
        // TODO: Strip the keywords, and split the identifier into its parts, with `Locale.CanonicalizedIdentifier` (the type behind `_LocaleImpl._canonical`) instead of looking for `@` and `_`. That type is not reachable from FoundationEssentials. Either move `_LocaleImpl` into FoundationEssentials, or move this function into `_LocaleImpl` and have a function in FoundationEssentials call down to it.
        func withoutKeywords(_ identifier: String) -> String { String(identifier.prefix(while: { $0 != "@" })) }

        /// `identifier` with each `-` replaced by `_`. It copies the UTF-8 bytes, because mapping over the characters would allocate an array. It returns `identifier` itself if there is no `-`.
        func withUnderscores(_ identifier: String) -> String {
            guard identifier.utf8.contains(UInt8(ascii: "-")) else { return identifier }
            return String(unsafeUninitializedCapacity: identifier.utf8.count) { buffer in
                var count = 0
                for byte in identifier.utf8 {
                    buffer[count] = byte == UInt8(ascii: "-") ? UInt8(ascii: "_") : byte
                    count += 1
                }
                return count
            }
        }

        /// The alias of the language of `identifier`, with the script and region of `identifier` put back, or `nil` if the language has no alias. It looks at the identifier before `Locale` canonicalizes it, because `Locale` turns `sh_RS` into `sr_RS`, and the alias is `sr_Latn_RS`.
        func languageAlias(for identifier: String) -> String? {
            let identifier = withUnderscores(identifier)
            guard let firstSeparator = identifier.firstIndex(of: "_"),
                  let replacement = localizationAliases[identifier[..<firstSeparator].lowercased()] else { return nil }
            // An alias with no script or region takes the script and region of the identifier, as in `mo_MD` to `ro_MD`.
            guard replacement.contains("_") else { return replacement + identifier[firstSeparator...] }
            // An alias that ends in a script takes the region of the identifier, if it has one, as in `sh_RS` to `sr_Latn_RS`. Any other alias already has its region, as in `prs_AF` to `fa_AF`.
            let endsInScript = replacement.count > 5 && replacement[replacement.index(replacement.endIndex, offsetBy: -5)] == "_"
            guard endsInScript, let lastSeparator = identifier.lastIndex(of: "_") else { return replacement }
            let lastSubtag = identifier[lastSeparator...]
            return lastSubtag.count <= 4 ? replacement + lastSubtag : replacement
        }

        /// Splits the script, a four-letter subtag right after the language, out of an identifier with `_` delimiters. Returns the identifier without the script, and the script with its first letter capitalized. The script is `nil` if there isn't one.
        func removingScript(from identifier: String) -> (identifier: String, script: String?) {
            guard let languageEnd = identifier.firstIndex(of: "_") else { return (identifier, nil) }
            let scriptEnd = identifier[identifier.index(after: languageEnd)...].firstIndex(of: "_") ?? identifier.endIndex
            let subtag = identifier[identifier.index(after: languageEnd)..<scriptEnd]
            guard subtag.count == 4, subtag.allSatisfy(\.isLetter) else { return (identifier, nil) }
            return (String(identifier[..<languageEnd]) + identifier[scriptEnd...], subtag.prefix(1).uppercased() + subtag.dropFirst().lowercased())
        }

        /// `identifier`, which has `_` delimiters, with `script` after its language.
        func inserting(script: String, into identifier: String) -> String {
            guard let languageEnd = identifier.firstIndex(of: "_") else { return identifier + "_" + script }
            return identifier[..<languageEnd] + "_" + script + identifier[languageEnd...]
        }

        /// The form of an identifier that is compared when matching localizations: no keywords, `Locale`'s canonical identifier with `_` delimiters, and the aliases in `localizationAliases` applied. An identifier keeps its script, even a default script such as `Latn` for `en`, which `Locale` removes from the hyphen form.
        func normalized(_ identifier: String) -> String {
            let base = withoutKeywords(identifier)
            // A legacy name such as "English" or "chinese" is a single word, in any case.
            if !base.contains(where: { $0 == "_" || $0 == "-" }), let alias = localizationAliases[base.lowercased()] {
                return alias
            }
            if let alias = languageAlias(for: base) {
                return alias
            }
            let underscoredBase = withUnderscores(base)
            // ICU keeps `no` as a language of its own, where `Locale` canonicalizes it to `nb`. The only exception is `no_NO`, which the alias table changes to `nb_NO`.
            let isNorwegian = underscoredBase.prefix(while: { $0 != "_" }).lowercased() == "no"
            if isNorwegian, hasSameBaseName(base, "no_NO"), let alias = localizationAliases["no_NO"] {
                return alias
            }
            let (baseWithoutScript, script) = removingScript(from: underscoredBase)
            let canonicalIdentifier = withUnderscores(Locale(identifier: script == nil ? base : baseWithoutScript).identifier)
            let keptCanonicalIdentifier = isNorwegian && canonicalIdentifier.prefix(while: { $0 != "_" }) == "nb" ? "no" + canonicalIdentifier.dropFirst(2) : canonicalIdentifier
            let canonical = script.map { inserting(script: $0, into: keptCanonicalIdentifier) } ?? keptCanonicalIdentifier
            return localizationAliases[canonical] ?? canonical
        }

        /// Whether two identifiers have the same base name, as `uloc_getBaseName` returns it: the identifier without its keywords, with `_` delimiters and `uloc`'s capitalization. It compares the UTF-8 bytes in place, treating `-` as `_` and ignoring case, which is equivalent to comparing the base names without creating them.
        // TODO: `Locale` should be able to provide this. Find out whether it, or its canonicalizer, already has base-name logic that can replace this function.
        func hasSameBaseName(_ first: String, _ second: String) -> Bool {
            func baseNameBytes(_ identifier: String) -> some Sequence<UInt8> {
                identifier.utf8.prefix(while: { $0 != UInt8(ascii: "@") }).lazy.map { byte in
                    switch byte {
                    case UInt8(ascii: "-"): UInt8(ascii: "_")
                    case UInt8(ascii: "A")...UInt8(ascii: "Z"): byte + (UInt8(ascii: "a") - UInt8(ascii: "A"))
                    default: byte
                    }
                }
            }
            return baseNameBytes(first).elementsEqual(baseNameBytes(second))
        }

        /// The language subtag of a normalized identifier.
        func language(of normalizedIdentifier: String) -> Substring {
            normalizedIdentifier.prefix(while: { $0 != "_" })
        }

        /// The region (or country) subtag of a normalized identifier, after its language and optional script, or `nil` if it has none.
        func country(of normalizedIdentifier: String) -> Substring? {
            let afterLanguage = normalizedIdentifier.drop(while: { $0 != "_" }).dropFirst()
            var subtag = afterLanguage.prefix(while: { $0 != "_" })
            // A four-letter subtag is the script, so the region comes after it.
            if subtag.count == 4 { subtag = afterLanguage.dropFirst(5).prefix(while: { $0 != "_" }) }
            guard subtag.count == 2 || (subtag.count == 3 && subtag.allSatisfy(\.isNumber)) else { return nil }
            return subtag
        }

        /// Whether a normalized identifier has a region that is not the default region of its language. Such a region would not be removed by `uloc_minimizeSubtags`. `ualoc_localizationsToUse` leaves out `es_MX` and `zh_Hant_TW`.
        func hasNonDefaultCountry(_ normalizedIdentifier: String) -> Bool {
            guard let country = country(of: normalizedIdentifier), normalizedIdentifier != "es_MX", normalizedIdentifier != "zh_Hant_TW" else { return false }
            return defaultRegion(forLanguage: language(of: normalizedIdentifier)).map { $0 != country } ?? true
        }

        var primaryResult = (score: Int.max, index: 0)
        // Brazilian Portuguese is not a match for European Portuguese unless nothing else matches.
        var portugueseFallbackIndex: Int?
        // Only the first preferred language that matches an available localization contributes to the result.
        for preferredStr in preferredLocalizations where primaryResult.score == Int.max {
            // An available localization with the same base name is the best match, wherever it is in the list.
            if let exactIndex = availableLocalizations.firstIndex(where: { hasSameBaseName($0, preferredStr) }) {
                primaryResult = (score: -1, index: exactIndex)
                continue
            }
            let preferredNormalized = normalized(preferredStr)
            for (availableIndex, availableStr) in availableLocalizations.enumerated() {
                let availableNormalized = normalized(availableStr)
                if preferredNormalized == availableNormalized {
                    primaryResult = (score: 0, index: availableIndex)
                    break
                }

                // Find the closest ancestor of the preferred locale that the available locale also has. The score is the total distance up both chains.
                for (preferredScore, preferredAncestor) in lineage(of: preferredNormalized).enumerated() {
                    guard let availableOffset = lineage(of: availableNormalized).enumerated().first(where: { $0.element == preferredAncestor })?.offset else { continue }
                    // To prefer the default country, an available locale whose country isn't the default counts as having its own identifier twice at the start of its chain.
                    let availableScore = availableOffset == 0 ? 0 : availableOffset + (hasNonDefaultCountry(availableNormalized) ? 1 : 0)
                    // Locales with different languages, such as `yue` and `zh`, score one point worse.
                    let score = preferredScore + availableScore + (language(of: preferredNormalized) != language(of: availableNormalized) ? 1 : 0)
                    if preferredNormalized == "pt_PT" && availableNormalized == "pt_BR" {
                        portugueseFallbackIndex = availableIndex
                    } else if score < primaryResult.score {
                        primaryResult = (score: score, index: availableIndex)
                    }
                    break
                }
            }
        }
        // If the match is not exact and has a country, a later preferred language with the same language that exactly matches an available localization is a better match. For example, with preferred languages `fr-CH` and `fr-CA`, and available localizations `fr-FR` and `fr-CA`, the match is `fr-CA`, not `fr-FR`. A match with no country is kept, so that `en` is preferred over later preferred languages when it matches `en-US`. Chinese is left out because this caused problems for it.
        if primaryResult.score > 0 && primaryResult.score < Int.max {
            let matchLanguage = language(of: normalized(availableLocalizations[primaryResult.index]))
            if country(of: normalized(availableLocalizations[primaryResult.index])) != nil && matchLanguage != "zh" {
                refinement: for preferredStr in preferredLocalizations where language(of: normalized(preferredStr)) == matchLanguage {
                    let preferredNormalized = normalized(preferredStr)
                    for (availableIndex, availableStr) in availableLocalizations.enumerated() {
                        if hasSameBaseName(preferredStr, availableStr) || preferredNormalized == normalized(availableStr) {
                            primaryResult.index = availableIndex
                            break refinement
                        }
                    }
                }
            }
        }

        let bestIndex: Int
        if primaryResult.score < Int.max {
            bestIndex = primaryResult.index
        } else if let portugueseFallbackIndex {
            bestIndex = portugueseFallbackIndex
        } else {
            // "zxx" means "no linguistic content". It is the result when nothing else matches.
            return availableLocalizations.contains("zxx") ? ["zxx"] : nil
        }

        // Along with the best match, return every other available localization that is in the best match's chain of ancestors, from the nearest ancestor to the farthest. Another localization with the same identifier as the best match counts as being in the chain.
        // Traditional Chinese for Hong Kong also falls back to Traditional Chinese for Taiwan, even though the Taiwan locale is not in Hong Kong's chain of ancestors.
        let bestMatch = availableLocalizations[bestIndex]
        var results = [bestMatch]
        for ancestor in lineage(of: normalized(bestMatch)) {
            for (availableIndex, availableStr) in availableLocalizations.enumerated() where availableIndex != bestIndex {
                let availableNormalized = normalized(availableStr)
                if availableNormalized == ancestor || (ancestor == "zh_Hant_HK" && availableNormalized == "zh_Hant_TW") {
                    results.append(availableStr)
                }
            }
        }
        return results
    }
}
