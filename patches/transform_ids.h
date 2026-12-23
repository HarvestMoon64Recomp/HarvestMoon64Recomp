#ifndef __TRANSFORM_IDS_H__
#define __TRANSFORM_IDS_H__

#define MAP_TRANSFORM_ID_START              0x484D6400U
#define CORE_MAP_OBJECT_TRANSFORM_ID_START  0x484D6F00U
#define SPRITE_TRANSFORM_ID_START           0x484D7300U
#define GROUND_OBJECT_TRANSFORM_ID_START    0x484E4000U

// Each sprite has 256 ids for its individual bitmaps.
#define SPRITE_TRANSFORM_ID(sprite, bitmap) (SPRITE_TRANSFORM_ID_START + ((u32)(sprite) << 8) + (bitmap))

#endif
