/*

  u8g2_box.c

  Universal 8bit Graphics Library (https://github.com/olikraus/u8g2/)

  Copyright (c) 2016, olikraus@gmail.com
  All rights reserved.

  Redistribution and use in source and binary forms, with or without modification, 
  are permitted provided that the following conditions are met:

  * Redistributions of source code must retain the above copyright notice, this list 
    of conditions and the following disclaimer.
    
  * Redistributions in binary form must reproduce the above copyright notice, this 
    list of conditions and the following disclaimer in the documentation and/or other 
    materials provided with the distribution.

  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND 
  CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, 
  INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF 
  MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE 
  DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR 
  CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, 
  SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT 
  NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
  LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER 
  CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, 
  STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) 
  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF 
  ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.  

*/

#include "u8g2.h"

/*
  draw a filled box
  restriction: does not work for w = 0 or h = 0
*/
void u8g2_DrawBox(u8g2_t* u8g2, u8g2_uint_t x, u8g2_uint_t y, u8g2_uint_t w, u8g2_uint_t h) {
#ifdef U8G2_WITH_INTERSECTION
    if(u8g2_IsIntersection(u8g2, x, y, x + w, y + h) == 0) return;
#endif /* U8G2_WITH_INTERSECTION */
    while(h != 0) {
        u8g2_DrawHVLine(u8g2, x, y, w, 0);
        y++;
        h--;
    }
}

/*
  draw a frame (empty box)
  restriction: does not work for w = 0 or h = 0
  ToDo:
    pixel in the corners are drawn twice. This could be optimized.
*/
void u8g2_DrawFrame(u8g2_t* u8g2, u8g2_uint_t x, u8g2_uint_t y, u8g2_uint_t w, u8g2_uint_t h) {
    u8g2_uint_t xtmp = x;

#ifdef U8G2_WITH_INTERSECTION
    if(u8g2_IsIntersection(u8g2, x, y, x + w, y + h) == 0) return;
#endif /* U8G2_WITH_INTERSECTION */

    u8g2_DrawHVLine(u8g2, x, y, w, 0);
    u8g2_DrawHVLine(u8g2, x, y, h, 1);
    x += w;
    x--;
    u8g2_DrawHVLine(u8g2, x, y, h, 1);
    y += h;
    y--;
    u8g2_DrawHVLine(u8g2, xtmp, y, w, 0);
}

/*
  With a radius of 1 the straight parts can do all of it, only the pixels in the corners are missing.
  Not for XOR: some parts overlap.
*/
static uint8_t
    u8g2_has_round_parts(u8g2_t* u8g2, u8g2_uint_t w, u8g2_uint_t h, u8g2_uint_t r) U8G2_NOINLINE;
static uint8_t u8g2_has_round_parts(u8g2_t* u8g2, u8g2_uint_t w, u8g2_uint_t h, u8g2_uint_t r) {
    return r != 1 || u8g2->draw_color > 1 || w < 3 || h < 3 || ((w | h) & 0x8000);
}

/* Straight parts of -2 to 0 pixels are left out */
#define U8G2_HAS_STRAIGHT_PART(len) ((u8g2_uint_t)((len) - 1) < 0xFFFD)

void u8g2_DrawRBox(
    u8g2_t* u8g2,
    u8g2_uint_t x,
    u8g2_uint_t y,
    u8g2_uint_t w,
    u8g2_uint_t h,
    u8g2_uint_t r) {
#ifdef U8G2_WITH_INTERSECTION
    if(u8g2_IsIntersection(u8g2, x, y, x + w, y + h) == 0) return;
#endif /* U8G2_WITH_INTERSECTION */

    if(u8g2_has_round_parts(u8g2, w, h, r)) {
        const u8g2_uint_t xl = x + r;
        const u8g2_uint_t yu = y + r;
        const u8g2_uint_t xr = x + w - r - 1;
        const u8g2_uint_t yl = y + h - r - 1;
        u8g2_DrawDisc(u8g2, xl, yu, r, U8G2_DRAW_UPPER_LEFT);
        u8g2_DrawDisc(u8g2, xr, yu, r, U8G2_DRAW_UPPER_RIGHT);
        u8g2_DrawDisc(u8g2, xl, yl, r, U8G2_DRAW_LOWER_LEFT);
        u8g2_DrawDisc(u8g2, xr, yl, r, U8G2_DRAW_LOWER_RIGHT);
        r++; /* the discs also did the line through their middle */
    }

    const u8g2_uint_t ww = w - 2 * r;
    if(U8G2_HAS_STRAIGHT_PART(ww)) {
        u8g2_DrawBox(u8g2, x + r, y, ww, r);
        u8g2_DrawBox(u8g2, x + r, y + h - r, ww, r);
    }

    const u8g2_uint_t hh = h - 2 * r;
    if(U8G2_HAS_STRAIGHT_PART(hh)) {
        u8g2_DrawBox(u8g2, x, y + r, w, hh);
    }
}

void u8g2_DrawRFrame(
    u8g2_t* u8g2,
    u8g2_uint_t x,
    u8g2_uint_t y,
    u8g2_uint_t w,
    u8g2_uint_t h,
    u8g2_uint_t r) {
#ifdef U8G2_WITH_INTERSECTION
    if(u8g2_IsIntersection(u8g2, x, y, x + w, y + h) == 0) return;
#endif /* U8G2_WITH_INTERSECTION */

    if(u8g2_has_round_parts(u8g2, w, h, r)) {
        const u8g2_uint_t xl = x + r;
        const u8g2_uint_t yu = y + r;
        const u8g2_uint_t xr = x + w - r - 1;
        const u8g2_uint_t yl = y + h - r - 1;
        u8g2_DrawCircle(u8g2, xl, yu, r, U8G2_DRAW_UPPER_LEFT);
        u8g2_DrawCircle(u8g2, xr, yu, r, U8G2_DRAW_UPPER_RIGHT);
        u8g2_DrawCircle(u8g2, xl, yl, r, U8G2_DRAW_LOWER_LEFT);
        u8g2_DrawCircle(u8g2, xr, yl, r, U8G2_DRAW_LOWER_RIGHT);
        r++; /* the circles also did the line through their middle */
    }

    const u8g2_uint_t ww = w - 2 * r;
    if(U8G2_HAS_STRAIGHT_PART(ww)) {
        u8g2_DrawHLine(u8g2, x + r, y, ww);
        u8g2_DrawHLine(u8g2, x + r, y + h - 1, ww);
    }

    const u8g2_uint_t hh = h - 2 * r;
    if(U8G2_HAS_STRAIGHT_PART(hh)) {
        u8g2_DrawVLine(u8g2, x, y + r, hh);
        u8g2_DrawVLine(u8g2, x + w - 1, y + r, hh);
    }
}
