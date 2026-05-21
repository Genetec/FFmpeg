/*
<<<<<<<< HEAD:libavformat/lcevc.h
 * LCEVC helper functions for muxers
========
 * Copyright (c) 2024 Zhao Zhili
>>>>>>>> n8.1.1:libavcodec/wasm/hevc/idct.h
 *
 * This file is part of FFmpeg.
 *
 * FFmpeg is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * FFmpeg is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with FFmpeg; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA
 */

<<<<<<<< HEAD:libavformat/lcevc.h
#ifndef AVFORMAT_LCEVC_H
#define AVFORMAT_LCEVC_H

#include <stdint.h>
#include "avio.h"

typedef struct LCEVCDecoderConfigurationRecord {
    uint8_t  profile_idc;
    uint8_t  level_idc;
    uint8_t  chroma_format_idc;
    uint8_t  bit_depth_luma_minus8;
    uint8_t  bit_depth_chroma_minus8;
    uint32_t pic_width_in_luma_samples;
    uint32_t pic_height_in_luma_samples;
} LCEVCDecoderConfigurationRecord;

int ff_isom_write_lvcc(AVIOContext *pb, const uint8_t *data, int len);

int ff_lcvec_parse_config_record(LCEVCDecoderConfigurationRecord *lvcc,
                                 const uint8_t *buf, int size);

#endif /* AVFORMAT_LCEVC_H */
========
#ifndef AVCODEC_WASM_HEVC_IDCT_H
#define AVCODEC_WASM_HEVC_IDCT_H

#include <stdint.h>

void ff_hevc_idct_4x4_8_simd128(int16_t *coeffs, int col_limit);
void ff_hevc_idct_8x8_8_simd128(int16_t *coeffs, int col_limit);
void ff_hevc_idct_16x16_8_simd128(int16_t *coeffs, int col_limit);
void ff_hevc_idct_32x32_8_simd128(int16_t *coeffs, int col_limit);

void ff_hevc_idct_4x4_10_simd128(int16_t *coeffs, int col_limit);
void ff_hevc_idct_8x8_10_simd128(int16_t *coeffs, int col_limit);
void ff_hevc_idct_16x16_10_simd128(int16_t *coeffs, int col_limit);
void ff_hevc_idct_32x32_10_simd128(int16_t *coeffs, int col_limit);

#endif /* AVCODEC_WASM_HEVC_IDCT_H */
>>>>>>>> n8.1.1:libavcodec/wasm/hevc/idct.h
