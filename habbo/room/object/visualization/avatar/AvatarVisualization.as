package com.sulake.habbo.room.object.visualization.avatar
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_5992;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.avatar.animation.ISpriteDataContainer;
   import com.sulake.habbo.avatar.animation._SafeCls_6150;
   import com.sulake.habbo.avatar.animation._SafeCls_6214;
   import com.sulake.habbo.avatar.enum._SafeCls_6217;
   import com.sulake.habbo.room.object.visualization.avatar.additions.FloatingIdleZ;
   import com.sulake.habbo.room.object.visualization.avatar.additions.GameClickTarget;
   import com.sulake.habbo.room.object.visualization.avatar.additions.GuideStatusBubble;
   import com.sulake.habbo.room.object.visualization.avatar.additions.MutedBubble;
   import com.sulake.habbo.room.object.visualization.avatar.additions.NumberBubble;
   import com.sulake.habbo.room.object.visualization.avatar.additions.TypingBubble;
   import com.sulake.habbo.room.object.visualization.avatar.additions._SafeCls_6172;
   import com.sulake.habbo.room.object.visualization.avatar.additions._SafeCls_6277;
   import com.sulake.room.data.RoomObjectSpriteData;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.enum.RoomObjectSpriteType;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   import flash.filters.BitmapFilter;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class AvatarVisualization extends RoomObjectSpriteVisualization implements _SafeCls_4502, _SafeCls_5992
   {
      
      private static const AVATAR_SPRITE_TAG:String = "avatar";
      
      private static const AVATAR_SPRITE_DEFAULT_DEPTH:Number = -0.01;
      
      private static const AVATAR_OWN_DEPTH_ADJUST:Number = 0.001;
      
      private static const AVATAR_SPRITE_LAYING_DEPTH:Number = -0.409;
      
      private static const BASE_Y_SCALE:int = 1000;
      
      private static const ANIMATION_FRAME_UPDATE_INTERVAL:int = 2;
      
      private static const SNOWBOARDING_EFFECT:int = 97;
      
      private static const FREEZE_EFFECT:int = 218;
      
      private static const MAX_AVATARS_WITH_EFFECT:int = 3;
      
      private static const SPRITE_INDEX_AVATAR:int = 0;
      
      private static const _SafeStr_11011:int = 1;
      
      private static const INITIAL_RESERVED_SPRITES:int = 2;
      
      private static const ADDITION_ID_IDLE_BUBBLE:int = 1;
      
      private static const ADDITION_ID_TYPING_BUBBLE:int = 2;
      
      private static const ADDITION_ID_EXPRESSION:int = 3;
      
      private static const ADDITION_ID_NUMBER_BUBBLE:int = 4;
      
      private static const ADDITION_ID_GAME_CLICK_TARGET:int = 5;
      
      private static const ADDITION_ID_MUTED_BUBBLE:int = 6;
      
      private static const ADDITION_ID_GUIDE_STATUS_BUBBLE:int = 7;
      
      private static const DEFAULT_CANVAS_OFFSETS:Array = [0,0,0];
      
      private static const VARIABLE_HOLDER_FILTER:Array = [new ColorMatrixFilter([0.9,0,0,0,0,0,1,0,0,40,0,0,1,0,80,0,0,0,0.85,0]),new GlowFilter(12318714,1,4,4,4,1,true,false)];
      
      private var _lastAnimationUpdateTime:int = -1000;
      
      private const _SafeStr_10502:int = 41;
      
      private var _SafeStr_7767:AvatarVisualizationData = null;
      
      private var _avatars:_SafeCls_58;
      
      private var _SafeStr_7538:_SafeCls_58;
      
      private var _updatesUntilFrameUpdate:int = 0;
      
      private var _SafeStr_7087:Boolean;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_8670:int = 0;
      
      private var _shadowAsset:BitmapDataAsset;
      
      private var _forceUpdate:Boolean;
      
      private var _SafeStr_8308:int;
      
      private var _headAngle:int = -1;
      
      private var _SafeStr_8897:int = -1;
      
      private var _SafeStr_9240:int = -1;
      
      private var _SafeStr_9267:int = 2;
      
      private var _SafeStr_6738:_SafeCls_58;
      
      private var _SafeStr_8749:int = -1;
      
      private var _SafeStr_3734:String = "";
      
      private var _SafeStr_8909:String = "";
      
      private var _SafeStr_9228:Boolean = false;
      
      private var _SafeStr_8858:Boolean = false;
      
      private var _SafeStr_8407:Boolean = false;
      
      private var _SafeStr_2546:int = 0;
      
      private var _SafeStr_2517:int = 0;
      
      private var _SafeStr_3625:int = 0;
      
      private var _SafeStr_8937:int = 0;
      
      private var _SafeStr_9247:Boolean = false;
      
      private var _SafeStr_8710:Boolean = false;
      
      private var _SafeStr_9064:int = -1;
      
      private var _SafeStr_7414:int = 0;
      
      private var _SafeStr_8000:int = 0;
      
      private var _SafeStr_7254:int = 0;
      
      private var _geometryOffset:int = 0;
      
      private var _SafeStr_8963:int = 0;
      
      private var _SafeStr_7700:Boolean = false;
      
      private var _SafeStr_7856:Boolean = false;
      
      private var _SafeStr_8966:Boolean = false;
      
      private var _SafeStr_6585:_SafeCls_5991 = null;
      
      private var _SafeStr_9128:Boolean = false;
      
      private var _SafeStr_2472:Boolean;
      
      public function AvatarVisualization()
      {
         super();
         _avatars = new _SafeCls_58();
         _SafeStr_7538 = new _SafeCls_58();
         _SafeStr_7087 = false;
         _SafeStr_8308 = Math.random() * 200 + 200;
      }
      
      override public function dispose() : void
      {
         if(_avatars != null)
         {
            resetImages();
            _avatars.dispose();
            _SafeStr_7538.dispose();
            _avatars = null;
         }
         _SafeStr_7767 = null;
         _shadowAsset = null;
         if(_SafeStr_6738)
         {
            for each(var _loc1_ in _SafeStr_6738)
            {
               _loc1_.dispose();
            }
            _SafeStr_6738 = null;
         }
         super.dispose();
         _SafeStr_2472 = true;
      }
      
      override public function getSpriteList() : Array
      {
         var _loc17_:RoomObjectSpriteData = null;
         var _loc6_:RoomObjectSpriteData = null;
         var _loc11_:_SafeCls_6150 = null;
         var _loc18_:int = 0;
         var _loc1_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc19_:* = 0;
         var _loc8_:int = 0;
         var _loc7_:String = null;
         var _loc2_:BitmapDataAsset = null;
         var _loc12_:Rectangle = null;
         var _loc5_:String = null;
         if(_SafeStr_6585 == null)
         {
            return null;
         }
         var _loc3_:IRoomObjectSprite = getSprite(1);
         if(_loc3_)
         {
            _loc17_ = new RoomObjectSpriteData();
            _loc17_.alpha = _loc3_.alpha;
            _loc17_.x = _loc3_.offsetX;
            _loc17_.y = _loc3_.offsetY;
            _loc17_.name = _loc3_.assetName;
            _loc17_.width = _loc3_.width;
            _loc17_.height = _loc3_.height;
         }
         var _loc9_:Array = _SafeStr_6585.getServerRenderData();
         for each(var _loc10_ in _SafeStr_6585.getSprites())
         {
            _loc6_ = new RoomObjectSpriteData();
            _loc11_ = _SafeStr_6585.getLayerData(_loc10_);
            _loc18_ = 0;
            _loc1_ = _SafeStr_6585.getDirection();
            _loc13_ = _loc10_.getDirectionOffsetX(_loc1_);
            _loc14_ = _loc10_.getDirectionOffsetY(_loc1_);
            _loc15_ = _loc10_.getDirectionOffsetZ(_loc1_);
            _loc19_ = 0;
            if(_loc10_.hasDirections)
            {
               _loc19_ = _loc1_;
            }
            if(_loc11_ != null)
            {
               _loc18_ = _loc11_.animationFrame;
               _loc13_ += _loc11_.dx;
               _loc14_ += _loc11_.dy;
               _loc19_ += _loc11_.directionOffset;
            }
            _loc8_ = 64;
            if(_loc8_ < 48)
            {
               _loc13_ /= 2;
               _loc14_ /= 2;
            }
            if(_loc19_ < 0)
            {
               _loc19_ += 8;
            }
            else if(_loc19_ > 7)
            {
               _loc19_ -= 8;
            }
            _loc7_ = _SafeStr_6585.getScale() + "_" + _loc10_.member + "_" + _loc19_ + "_" + _loc18_;
            _loc2_ = _SafeStr_6585.getAsset(_loc7_);
            if(_loc2_ != null)
            {
               _loc6_.x = -_loc2_.offset.x - _loc8_ / 2 + _loc13_;
               _loc6_.y = -_loc2_.offset.y + _loc14_;
               if(_loc10_.hasStaticY)
               {
                  _loc6_.y += _SafeStr_8963 * _loc8_ / (2 * 1000);
               }
               if(_loc10_.ink == 33)
               {
                  _loc6_.blendMode = "add";
               }
               _loc6_.name = _loc7_;
               if(_SafeStr_7856)
               {
                  _loc6_.z = -0.409 - 0.001 * spriteCount * _loc15_;
               }
               else
               {
                  _loc6_.z = -0.001 * spriteCount * _loc15_;
               }
               _loc12_ = _loc2_.rectangle;
               if(_loc12_ == null)
               {
                  _loc6_.width = 60;
                  _loc6_.height = 60;
               }
               else
               {
                  _loc6_.width = _loc12_.width;
                  _loc6_.height = _loc12_.height;
               }
               _loc9_.push(_loc6_);
            }
         }
         var _loc4_:_SafeCls_6214 = _SafeStr_6585.avatarSpriteData;
         if(_loc4_ != null && _loc4_.paletteIsGrayscale)
         {
            _loc5_ = _loc4_.reds[0].toString();
            for each(var _loc16_ in _loc9_)
            {
               if(_loc16_.name.indexOf("h_std_fx") == -1 && _loc16_.name.indexOf("h_std_sd") == -1)
               {
                  _loc16_.color = _loc5_;
               }
            }
         }
         if(_loc17_)
         {
            _loc9_.push(_loc17_);
         }
         return _loc9_;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get angle() : int
      {
         return _SafeStr_8897;
      }
      
      public function get posture() : String
      {
         return _SafeStr_3734;
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         _SafeStr_7767 = param1 as AvatarVisualizationData;
         createSprites(2);
         return true;
      }
      
      private function updateModel(param1:IRoomObjectModel, param2:Number, param3:Boolean) : Boolean
      {
         var _loc7_:Boolean = false;
         var _loc4_:* = false;
         var _loc8_:int = 0;
         var _loc6_:String = null;
         var _loc9_:_SafeCls_6172 = null;
         var _loc5_:String = null;
         if(param1.getUpdateID() != _SafeStr_6733)
         {
            _loc7_ = false;
            _loc4_ = false;
            _loc8_ = 0;
            _loc6_ = "";
            _loc4_ = param1.getNumber("figure_talk") > 0 && param3;
            if(_loc4_ != _SafeStr_9228)
            {
               _SafeStr_9228 = _loc4_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("figure_expression"));
            if(_loc8_ != _SafeStr_2546)
            {
               _SafeStr_2546 = _loc8_;
               _loc7_ = true;
            }
            _loc4_ = param1.getNumber("figure_sleep") > 0;
            if(_loc4_ != _SafeStr_8858)
            {
               _SafeStr_8858 = _loc4_;
               _loc7_ = true;
            }
            _loc4_ = param1.getNumber("figure_blink") > 0 && param3;
            if(_loc4_ != _SafeStr_8407)
            {
               _SafeStr_8407 = _loc4_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("figure_gesture"));
            if(_loc8_ != _SafeStr_2517)
            {
               _SafeStr_2517 = _loc8_;
               _loc7_ = true;
            }
            _loc6_ = param1.getString("figure_posture");
            if(_loc6_ != _SafeStr_3734)
            {
               _SafeStr_3734 = _loc6_;
               _loc7_ = true;
            }
            _loc6_ = param1.getString("figure_posture_parameter");
            if(_loc6_ != _SafeStr_8909)
            {
               _SafeStr_8909 = _loc6_;
               _loc7_ = true;
            }
            _loc4_ = param1.getNumber("figure_can_stand_up") > 0;
            if(_loc4_ != _SafeStr_7700)
            {
               _SafeStr_7700 = _loc4_;
               _loc7_ = true;
            }
            _loc8_ = param1.getNumber("figure_vertical_offset") * 1000;
            if(_loc8_ != _SafeStr_8963)
            {
               _SafeStr_8963 = _loc8_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("figure_dance"));
            if(_loc8_ != _SafeStr_3625)
            {
               _SafeStr_3625 = _loc8_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("figure_effect"));
            if(_loc8_ != _SafeStr_7414)
            {
               _SafeStr_7414 = _loc8_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("figure_carry_object"));
            if(_loc8_ != _SafeStr_8000)
            {
               _SafeStr_8000 = _loc8_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("figure_use_object"));
            if(_loc8_ != _SafeStr_7254)
            {
               _SafeStr_7254 = _loc8_;
               _loc7_ = true;
            }
            _loc8_ = int(param1.getNumber("head_direction"));
            if(_loc8_ != _headAngle)
            {
               _headAngle = _loc8_;
               _loc7_ = true;
            }
            if(_SafeStr_8000 > 0 && param1.getNumber("figure_use_object") > 0)
            {
               if(_SafeStr_7254 != _SafeStr_8000)
               {
                  _SafeStr_7254 = _SafeStr_8000;
                  _loc7_ = true;
               }
            }
            else if(_SafeStr_7254 != 0)
            {
               _SafeStr_7254 = 0;
               _loc7_ = true;
            }
            _loc9_ = getAddition(1) as FloatingIdleZ;
            if(_SafeStr_8858)
            {
               if(!_loc9_)
               {
                  _loc9_ = addAddition(new FloatingIdleZ(1,this));
               }
               _loc7_ = true;
            }
            else if(_loc9_)
            {
               removeAddition(1);
            }
            _loc4_ = param1.getNumber("figure_is_muted") > 0;
            _loc9_ = getAddition(6) as MutedBubble;
            if(_loc4_)
            {
               if(!_loc9_)
               {
                  _loc9_ = addAddition(new MutedBubble(6,this));
               }
               removeAddition(2);
               _loc7_ = true;
            }
            else
            {
               if(_loc9_)
               {
                  removeAddition(6);
                  _loc7_ = true;
               }
               _loc4_ = param1.getNumber("figure_is_typing") > 0;
               _loc9_ = getAddition(2) as TypingBubble;
               if(_loc4_)
               {
                  if(!_loc9_)
                  {
                     _loc9_ = addAddition(new TypingBubble(2,this));
                  }
                  _loc7_ = true;
               }
               else if(_loc9_)
               {
                  removeAddition(2);
               }
            }
            _loc8_ = int(param1.getNumber("figure_guide_status"));
            if(_loc8_ != 0)
            {
               removeAddition(7);
               addAddition(new GuideStatusBubble(7,this,_loc8_));
               _loc7_ = true;
            }
            else if(getAddition(7) as GuideStatusBubble != null)
            {
               removeAddition(7);
               _loc7_ = true;
            }
            _loc4_ = param1.getNumber("figure_is_playing_game") > 0;
            _loc9_ = getAddition(5) as GameClickTarget;
            if(_loc4_)
            {
               if(!_loc9_)
               {
                  _loc9_ = addAddition(new GameClickTarget(5));
               }
               _loc7_ = true;
            }
            else if(_loc9_)
            {
               removeAddition(5);
            }
            _loc8_ = int(param1.getNumber("figure_number_value"));
            _loc9_ = getAddition(4) as NumberBubble;
            if(_loc8_ > 0)
            {
               if(!_loc9_)
               {
                  _loc9_ = addAddition(new NumberBubble(4,_loc8_,this));
               }
               _loc7_ = true;
            }
            else if(_loc9_)
            {
               removeAddition(4);
            }
            _loc8_ = int(param1.getNumber("figure_expression"));
            _loc9_ = getAddition(3);
            if(_loc8_ > 0)
            {
               if(!_loc9_)
               {
                  _loc9_ = _SafeCls_6277.make(3,_loc8_,this);
                  if(_loc9_)
                  {
                     addAddition(_loc9_);
                  }
               }
            }
            else if(_loc9_)
            {
               removeAddition(3);
            }
            validateActions(param2);
            _loc6_ = param1.getString("gender");
            if(_loc6_ != _SafeStr_2253)
            {
               _SafeStr_2253 = _loc6_;
               _loc7_ = true;
            }
            _loc5_ = param1.getString("figure");
            if(updateFigure(_loc5_))
            {
               _loc7_ = true;
            }
            if(param1.hasNumber("figure_sign"))
            {
               _loc8_ = int(param1.getNumber("figure_sign"));
               if(_loc8_ != _SafeStr_9064)
               {
                  _loc7_ = true;
                  _SafeStr_9064 = _loc8_;
               }
            }
            _loc4_ = param1.getNumber("figure_highlight_enable") > 0;
            if(_loc4_ != _SafeStr_9247)
            {
               _SafeStr_9247 = _loc4_;
               _loc7_ = true;
            }
            if(_SafeStr_9247)
            {
               _loc8_ = int(param1.getNumber("figure_highlight"));
               if(_loc8_ != _SafeStr_8937)
               {
                  _SafeStr_8937 = _loc8_;
                  _loc7_ = true;
               }
            }
            _loc4_ = param1.getNumber("figure_highlight_variable_holder") > 0;
            if(_loc4_ != _SafeStr_8710)
            {
               _SafeStr_8710 = _loc4_;
               _loc7_ = true;
            }
            _loc4_ = param1.getNumber("own_user") > 0;
            if(_loc4_ != _SafeStr_9128)
            {
               _SafeStr_9128 = _loc4_;
               _loc7_ = true;
            }
            _SafeStr_6733 = param1.getUpdateID();
            return _loc7_;
         }
         return false;
      }
      
      private function updateFigure(param1:String) : Boolean
      {
         if(_SafeStr_2519 != param1)
         {
            _SafeStr_2519 = param1;
            resetImages();
            return true;
         }
         return false;
      }
      
      private function resetImages() : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in _avatars)
         {
            if(_loc2_)
            {
               _loc2_.dispose();
            }
         }
         for each(_loc2_ in _SafeStr_7538)
         {
            if(_loc2_)
            {
               _loc2_.dispose();
            }
         }
         _avatars.reset();
         _SafeStr_7538.reset();
         _SafeStr_6585 = null;
         var _loc1_:IRoomObjectSprite = getSprite(0);
         if(_loc1_ != null)
         {
            _loc1_.asset = null;
            _loc1_.alpha = 255;
         }
      }
      
      private function validateActions(param1:Number) : void
      {
         if(param1 < 48)
         {
            _SafeStr_8407 = false;
         }
         if(_SafeStr_3734 == "sit" || _SafeStr_3734 == "lay")
         {
            _geometryOffset = param1 / 2;
         }
         else
         {
            _geometryOffset = 0;
         }
         _SafeStr_8966 = false;
         _SafeStr_7856 = false;
         if(_SafeStr_3734 == "lay")
         {
            _SafeStr_7856 = true;
            var _loc2_:int = int(_SafeStr_8909);
         }
      }
      
      private function getAvatarImage(param1:Number, param2:int) : _SafeCls_5991
      {
         var _loc4_:_SafeCls_5991 = null;
         var _loc5_:_SafeCls_5991 = null;
         var _loc3_:String = "avatarImage" + param1.toString();
         if(param2 == 0)
         {
            _loc4_ = _avatars.getValue(_loc3_) as _SafeCls_5991;
         }
         else
         {
            _loc3_ += "-" + param2;
            _loc4_ = _SafeStr_7538.getValue(_loc3_) as _SafeCls_5991;
            if(_loc4_)
            {
               _loc4_.forceActionUpdate();
            }
         }
         if(_loc4_ == null)
         {
            _loc4_ = _SafeStr_7767.getAvatar(_SafeStr_2519,param1,_SafeStr_2253,this,this);
            if(_loc4_ != null)
            {
               if(param2 == 0)
               {
                  _avatars.add(_loc3_,_loc4_);
               }
               else
               {
                  if(_SafeStr_7538.length >= 3)
                  {
                     _loc5_ = _SafeStr_7538.remove(_SafeStr_7538.getKey(0));
                     if(_loc5_)
                     {
                        _loc5_.dispose();
                     }
                  }
                  _SafeStr_7538.add(_loc3_,_loc4_);
               }
            }
         }
         return _loc4_;
      }
      
      public function getAvatarRendererAsset(param1:String) : IAsset
      {
         return _SafeStr_7767 ? _SafeStr_7767.getAvatarRendererAsset(param1) : null;
      }
      
      private function updateObject(param1:IRoomObject, param2:IRoomGeometry, param3:Boolean, param4:Boolean = false) : Boolean
      {
         var _loc6_:* = false;
         var _loc5_:int = 0;
         var _loc7_:* = 0;
         if(param4 || _SafeStr_7911 != param1.getUpdateID() || _SafeStr_8749 != param2.updateId)
         {
            _loc6_ = param3;
            _loc5_ = param1.getDirection().x - param2.direction.x;
            _loc5_ = (_loc5_ % 360 + 360) % 360;
            if(_SafeStr_3734 == "sit" && _SafeStr_7700)
            {
               _loc5_ -= _loc5_ % 90 - 45;
            }
            _loc7_ = _headAngle;
            if(_SafeStr_3734 == "float")
            {
               _loc7_ = _loc5_;
            }
            else
            {
               _loc7_ -= param2.direction.x;
            }
            _loc7_ = (_loc7_ % 360 + 360) % 360;
            if(_SafeStr_3734 == "sit" && _SafeStr_7700 || _SafeStr_3734 == "swdieback" || _SafeStr_3734 == "swdiefront")
            {
               _loc7_ -= _loc7_ % 90 - 45;
            }
            if(_loc5_ != _SafeStr_8897 || param4)
            {
               _loc6_ = true;
               _SafeStr_8897 = _loc5_;
               _loc5_ -= 112.5;
               _loc5_ = (_loc5_ + 360) % 360;
               _SafeStr_6585.setDirectionAngle("full",_loc5_);
            }
            if(_loc7_ != _SafeStr_9240 || param4)
            {
               _loc6_ = true;
               _SafeStr_9240 = _loc7_;
               if(_SafeStr_9240 != _SafeStr_8897)
               {
                  _loc7_ -= 112.5;
                  _loc7_ = (_loc7_ + 360) % 360;
                  _SafeStr_6585.setDirectionAngle("head",_loc7_);
               }
            }
            _SafeStr_7911 = param1.getUpdateID();
            _SafeStr_8749 = param2.updateId;
            return _loc6_;
         }
         return false;
      }
      
      private function updateShadow(param1:Number) : void
      {
         var _loc5_:IRoomObjectSprite = getSprite(1);
         _shadowAsset = null;
         var _loc4_:Boolean = _SafeStr_3734 == "mv" || _SafeStr_3734 == "std" || _SafeStr_3734 == "sit" && _SafeStr_7700;
         if(_SafeStr_7414 == 97 || _SafeStr_7414 == 218)
         {
            _loc4_ = false;
         }
         if(_loc4_)
         {
            _loc5_.visible = true;
            if(_shadowAsset == null || param1 != _SafeStr_6676)
            {
               var _loc2_:int = 0;
               var _loc3_:int = 0;
               if(param1 < 48)
               {
                  _loc5_.libraryAssetName = "sh_std_sd_1_0_0";
                  _shadowAsset = _SafeStr_6585.getAsset(_loc5_.libraryAssetName);
                  _loc2_ = -8;
                  _loc3_ = _SafeStr_7700 ? 6 : -3;
               }
               else
               {
                  _loc5_.libraryAssetName = "h_std_sd_1_0_0";
                  _shadowAsset = _SafeStr_6585.getAsset(_loc5_.libraryAssetName);
                  _loc2_ = -17;
                  _loc3_ = _SafeStr_7700 ? 10 : -7;
               }
               if(_shadowAsset != null)
               {
                  _loc5_.asset = _shadowAsset.content as BitmapData;
                  _loc5_.offsetX = 0;
                  _loc5_.offsetY = 0;
                  _loc5_.alpha = 50;
                  _loc5_.relativeDepth = 1;
               }
               else
               {
                  _loc5_.visible = false;
               }
            }
         }
         else
         {
            _shadowAsset = null;
            _loc5_.visible = false;
         }
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc38_:IRoomObject = object;
         if(_loc38_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_7767 == null)
         {
            return;
         }
         if(--_SafeStr_8308 <= 0 && _SafeStr_6585)
         {
            _SafeStr_6585.disposeInactiveActionCache();
            _SafeStr_8308 = 500;
         }
         var _loc15_:* = param2 >= _lastAnimationUpdateTime + 41;
         if(_loc15_)
         {
            _lastAnimationUpdateTime += 41;
            if(_lastAnimationUpdateTime + 41 < param2)
            {
               _lastAnimationUpdateTime = param2 - 41;
            }
         }
         var _loc23_:IRoomObjectModel = _loc38_.getModel();
         var _loc11_:Number = param1.scale;
         var _loc20_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc34_:int = _SafeStr_7414;
         var _loc40_:Boolean = false;
         var _loc32_:Boolean = updateModel(_loc23_,_loc11_,param3);
         if(_forceUpdate)
         {
            resetImages();
            _forceUpdate = false;
         }
         if(_loc32_ || _loc11_ != _SafeStr_6676 || _SafeStr_6585 == null)
         {
            if(_loc11_ != _SafeStr_6676)
            {
               _loc20_ = true;
               validateActions(_loc11_);
            }
            if(_loc34_ != _SafeStr_7414)
            {
               _loc40_ = true;
            }
            if(_loc20_ || _SafeStr_6585 == null || _loc40_)
            {
               _SafeStr_6585 = getAvatarImage(_loc11_,_SafeStr_7414);
               if(_SafeStr_6585 == null)
               {
                  return;
               }
               var _loc7_:Boolean = true;
               var _loc10_:IRoomObjectSprite = getSprite(0);
               if(_loc10_ && _SafeStr_6585 && _SafeStr_6585.isPlaceholder())
               {
                  null.alpha = 150;
               }
            }
            if(_SafeStr_6585 == null)
            {
               return;
            }
            if(_loc40_ && _SafeStr_6585.animationHasResetOnToggle)
            {
               _SafeStr_6585.resetAnimationFrameCounter();
            }
            updateShadow(_loc11_);
            _loc9_ = updateObject(_loc38_,param1,param3,true);
            updateActions(_SafeStr_6585);
            if(_SafeStr_6738)
            {
               _loc5_ = _SafeStr_9267;
               for each(var _loc24_ in _SafeStr_6738)
               {
                  _loc24_.update(getSprite(_loc5_++),_loc11_);
               }
            }
            _SafeStr_6676 = _loc11_;
         }
         else
         {
            _loc9_ = updateObject(_loc38_,param1,param3);
         }
         if(_loc15_ && _SafeStr_6738)
         {
            _loc5_ = _SafeStr_9267;
            for each(_loc24_ in _SafeStr_6738)
            {
               if(_loc24_.animate(getSprite(_loc5_++)))
               {
                  increaseUpdateId();
               }
            }
         }
         var _loc39_:Boolean = _loc9_ || _loc32_ || _loc20_;
         var _loc29_:Boolean = (_SafeStr_7087 || _SafeStr_8670 > 0) && param3 && _loc15_;
         if(_loc39_)
         {
            _SafeStr_8670 = 2;
         }
         if(_loc39_ || _loc29_)
         {
            increaseUpdateId();
            if(_loc15_)
            {
               _SafeStr_8670 = _SafeStr_8670 - 1;
               _updatesUntilFrameUpdate = _updatesUntilFrameUpdate - 1;
            }
            if(!(_updatesUntilFrameUpdate <= 0 || _loc20_ || _loc32_))
            {
               return;
            }
            _SafeStr_6585.updateAnimationByFrames(1);
            _updatesUntilFrameUpdate = 2;
            var _loc18_:Array = _SafeStr_6585.getCanvasOffsets();
            if(_loc18_ == null || null.length < 3)
            {
               _loc18_ = DEFAULT_CANVAS_OFFSETS;
            }
            var _loc22_:IRoomObjectSprite = getSprite(0);
            if(_loc22_ != null)
            {
               var _loc26_:BitmapData = _SafeStr_6585.getImage("full",_SafeStr_8937 || _SafeStr_8710);
               if(_loc26_ != null)
               {
                  if(_SafeStr_8937)
                  {
                     var _loc35_:BitmapFilter = new GlowFilter(16777215,1,6,6);
                     null.applyFilter(null,null.rect,new Point(0,0),null);
                  }
                  else if(_SafeStr_8710)
                  {
                     for each(_loc35_ in VARIABLE_HOLDER_FILTER)
                     {
                        null.applyFilter(null,null.rect,new Point(0,0),null);
                     }
                  }
                  null.asset = null;
               }
               if(null.asset)
               {
                  null.offsetX = -1 * _loc11_ / 2 + null[0] - (null.asset.width - _loc11_) / 2;
                  null.offsetY = -null.asset.height + _loc11_ / 4 + null[1] + _geometryOffset;
                  if(_SafeStr_3734 == "swdieback" || _SafeStr_3734 == "swdiefront")
                  {
                     null.offsetY += 20 * _loc11_ / 32;
                  }
               }
               if(_SafeStr_7856)
               {
                  if(_SafeStr_8966)
                  {
                     null.relativeDepth = -0.5;
                  }
                  else
                  {
                     null.relativeDepth = -0.409 + null[2];
                  }
               }
               else
               {
                  null.relativeDepth = -0.01 + null[2];
               }
               if(_SafeStr_9128)
               {
                  null.relativeDepth -= 0.001;
                  null.spriteType = RoomObjectSpriteType._SafeStr_9476;
               }
               else
               {
                  null.spriteType = RoomObjectSpriteType.AVATAR;
               }
            }
            _loc24_ = getAddition(2) as TypingBubble;
            if(_loc24_)
            {
               if(!_SafeStr_7856)
               {
                  TypingBubble(_loc24_).relativeDepth = -0.01 - 0.01 + null[2];
               }
               else
               {
                  TypingBubble(_loc24_).relativeDepth = -0.409 - 0.01 + null[2];
               }
            }
            _SafeStr_7087 = _SafeStr_6585.isAnimating();
            var _loc33_:int = 2;
            var _loc27_:int = _SafeStr_6585.getDirection();
            for each(var _loc14_ in _SafeStr_6585.getSprites())
            {
               if(_loc14_.id == "avatar")
               {
                  _loc22_ = getSprite(0);
                  var _loc28_:_SafeCls_6150 = _SafeStr_6585.getLayerData(_loc14_);
                  var _loc13_:int = _loc14_.getDirectionOffsetX(0);
                  var _loc12_:int = _loc14_.getDirectionOffsetY(0);
                  if(_loc11_ < 48)
                  {
                     _loc13_ = 0 / 2;
                     _loc12_ = 0 / 2;
                  }
                  if(!_SafeStr_7700)
                  {
                     null.offsetX += 0;
                     null.offsetY += 0;
                  }
               }
               else
               {
                  _loc22_ = getSprite(0);
                  if(_loc22_ != null)
                  {
                     null.alphaTolerance = 256;
                     null.visible = true;
                     var _loc16_:_SafeCls_6150 = _SafeStr_6585.getLayerData(_loc14_);
                     var _loc41_:int = 0;
                     var _loc17_:int = _loc14_.getDirectionOffsetX(0);
                     var _loc19_:int = _loc14_.getDirectionOffsetY(0);
                     var _loc21_:int = _loc14_.getDirectionOffsetZ(0);
                     var _loc25_:int = 0;
                     if(_loc14_.hasDirections)
                     {
                        _loc25_ = 0;
                     }
                     if(_loc11_ < 48)
                     {
                        _loc17_ = 0 / 2;
                        _loc19_ = 0 / 2;
                     }
                     var _loc30_:String = _SafeStr_6585.getScale() + "_" + _loc14_.member + "_" + 0 + "_" + 0;
                     var _loc6_:BitmapDataAsset = _SafeStr_6585.getAsset(null);
                     var _loc31_:int = _SafeStr_6585.getScale() == "sh" ? 32 : 64;
                     var _loc8_:Boolean = false;
                     if(_SafeStr_6585.getScale() == "sh")
                     {
                        _loc30_ = "h_" + _loc14_.member + "_" + 0 + "_" + 0;
                        _loc6_ = _SafeStr_6585.getAsset(null);
                        _loc8_ = true;
                     }
                  }
                  else
                  {
                     _loc33_++;
                  }
               }
            }
         }
      }
      
      private function updateActions(param1:_SafeCls_5991) : void
      {
         var _loc3_:String = null;
         if(param1 == null)
         {
            return;
         }
         param1.initActionAppends();
         param1.appendAction("posture",_SafeStr_3734,_SafeStr_8909);
         if(_SafeStr_2517 > 0)
         {
            param1.appendAction("gest",_SafeCls_6217.getGesture(_SafeStr_2517));
         }
         if(_SafeStr_3625 > 0)
         {
            param1.appendAction("dance",_SafeStr_3625);
         }
         if(_SafeStr_9064 > -1)
         {
            param1.appendAction("sign",_SafeStr_9064);
         }
         if(_SafeStr_8000 > 0)
         {
            param1.appendAction("cri",_SafeStr_8000);
         }
         if(_SafeStr_7254 > 0)
         {
            param1.appendAction("usei",_SafeStr_7254);
         }
         if(_SafeStr_9228)
         {
            param1.appendAction("talk");
         }
         if(_SafeStr_8858 || _SafeStr_8407)
         {
            param1.appendAction("Sleep");
         }
         if(_SafeStr_2546 > 0)
         {
            _loc3_ = _SafeCls_6217.getExpression(_SafeStr_2546);
            if(_loc3_ != "")
            {
               var _loc7_:* = _loc3_;
               if("dance" !== _loc7_)
               {
                  param1.appendAction(_loc3_);
               }
               else
               {
                  param1.appendAction("dance",2);
               }
            }
         }
         if(_SafeStr_7414 > 0)
         {
            param1.appendAction("fx",_SafeStr_7414);
         }
         param1.endActionAppends();
         _SafeStr_7087 = param1.isAnimating();
         var _loc2_:int = 2;
         for each(var _loc4_ in _SafeStr_6585.getSprites())
         {
            if(_loc4_.id != "avatar")
            {
               _loc2_++;
            }
         }
         if(_loc2_ != spriteCount)
         {
            createSprites(_loc2_);
         }
         _SafeStr_9267 = _loc2_;
         if(_SafeStr_6738)
         {
            for each(var _loc6_ in _SafeStr_6738)
            {
               var _loc5_:IRoomObjectSprite = addSprite();
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         _forceUpdate = true;
      }
      
      public function avatarEffectReady(param1:int) : void
      {
         _forceUpdate = true;
      }
      
      protected function get numAdditions() : int
      {
         return _SafeStr_6738 ? _SafeStr_6738.length : 0;
      }
      
      public function addAddition(param1:_SafeCls_6172) : _SafeCls_6172
      {
         if(!_SafeStr_6738)
         {
            _SafeStr_6738 = new _SafeCls_58();
         }
         if(_SafeStr_6738.hasKey(param1.id))
         {
            throw new Error("Avatar addition with index " + param1.id + "already exists!");
         }
         _SafeStr_6738.add(param1.id,param1);
         return param1;
      }
      
      public function getAddition(param1:int) : _SafeCls_6172
      {
         return _SafeStr_6738 ? _SafeStr_6738[param1] : null;
      }
      
      public function removeAddition(param1:int) : void
      {
         var _loc2_:_SafeCls_6172 = getAddition(param1);
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_6738.remove(param1);
         _loc2_.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5992 = "_-D1S"
 * @identifier _SafeCls_6150 = "_-Cs"
 * @identifier _SafeCls_6172 = "_-CT"
 * @identifier _SafeCls_6214 = "_-Qw"
 * @identifier _SafeCls_6217 = "_-X1X"
 * @identifier _SafeCls_6277 = "_-xL"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2517 = "_-a1f"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2546 = "_-41Z"
 * @identifier _SafeStr_3625 = "_-P11"
 * @identifier _SafeStr_3734 = "_-J1M"
 * @identifier _SafeStr_6585 = "_-A21"
 * @identifier _SafeStr_6676 = "_-s3"
 * @identifier _SafeStr_6733 = "_-VR"
 * @identifier _SafeStr_6738 = "_-A1u"
 * @identifier _SafeStr_7087 = "_-A26"
 * @identifier _SafeStr_7254 = "_-02P"
 * @identifier _SafeStr_7414 = "_-72L"
 * @identifier _SafeStr_7538 = "_-Z9"
 * @identifier _SafeStr_7700 = "_-Dm"
 * @identifier _SafeStr_7767 = "_-uH"
 * @identifier _SafeStr_7856 = "_-Ro"
 * @identifier _SafeStr_7911 = "_-d1k"
 * @identifier _SafeStr_8000 = "_-81U"
 * @identifier _SafeStr_8308 = "_-YP"
 * @identifier _SafeStr_8407 = "_-Ta"
 * @identifier _SafeStr_8670 = "_-RY"
 * @identifier _SafeStr_8710 = "_-22o"
 * @identifier _SafeStr_8749 = "_-Z1D"
 * @identifier _SafeStr_8858 = "_-92H"
 * @identifier _SafeStr_8897 = "_-71Z"
 * @identifier _SafeStr_8909 = "_-m12"
 * @identifier _SafeStr_8937 = "_-mg"
 * @identifier _SafeStr_8963 = "_-O1D"
 * @identifier _SafeStr_8966 = "_-42p"
 * @identifier _SafeStr_9064 = "_-521"
 * @identifier _SafeStr_9128 = "_-r1l"
 * @identifier _SafeStr_9228 = "_-C1z"
 * @identifier _SafeStr_9240 = "_-r1c"
 * @identifier _SafeStr_9247 = "_-4K"
 * @identifier _SafeStr_9267 = "_-l11"
 * @identifier _SafeStr_9476 = "_-N2f"
 * @identifier _SafeStr_10502 = "_-wl"
 * @identifier _SafeStr_11011 = "_-BK"
 */
