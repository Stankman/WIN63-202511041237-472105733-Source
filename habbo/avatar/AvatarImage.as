package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar.actions.ActionDefinition;
   import com.sulake.habbo.avatar.actions.ActiveActionData;
   import com.sulake.habbo.avatar.actions._SafeCls_6207;
   import com.sulake.habbo.avatar.actions._SafeCls_6170;
   import com.sulake.habbo.avatar.alias.AssetAliasCollection;
   import com.sulake.habbo.avatar.animation.Animation;
   import com.sulake.habbo.avatar.animation.ISpriteDataContainer;
   import com.sulake.habbo.avatar.animation._SafeCls_6150;
   import com.sulake.habbo.avatar.animation._SafeCls_6214;
   import com.sulake.habbo.avatar.cache.AvatarImageCache;
   import com.sulake.habbo.avatar.structure.AvatarCanvas;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.utils._SafeCls_6169;
   import flash.display.BitmapData;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class AvatarImage implements _SafeCls_5991, _SafeCls_47, _SafeCls_5992
   {
      
      private static const CHANNELS_EQUAL:String = "CHANNELS_EQUAL";
      
      private static const CHANNELS_UNIQUE:String = "CHANNELS_UNIQUE";
      
      private static const CHANNELS_RED:String = "CHANNELS_RED";
      
      private static const CHANNELS_GREEN:String = "CHANNELS_GREEN";
      
      private static const CHANNELS_BLUE:String = "CHANNELS_BLUE";
      
      private static const CHANNELS_SATURATED:String = "CHANNELS_SATURATED";
      
      private static const DEFAULT_ACTION:String = "Default";
      
      private static const DEFAULT_DIR:int = 2;
      
      private static const DEFAULT_AVATAR_SET:String = "full";
      
      private static const MAX_IDLE_FRAMES:* = 8;
      
      private static const MAX_OTHER_FRAMES:* = 4;
      
      private static const DEFAULT_POINT:Point = new Point(0,0);
      
      protected var _SafeStr_6590:AvatarStructure;
      
      protected var _SafeStr_3537:String;
      
      protected var _SafeStr_7095:int;
      
      protected var _headDirection:int;
      
      protected var _SafeStr_6686:_SafeCls_6170;
      
      protected var _SafeStr_2472:Boolean;
      
      protected var _SafeStr_7315:Array = [];
      
      protected var _assets:AssetAliasCollection;
      
      protected var _cache:AvatarImageCache;
      
      protected var _SafeStr_2519:AvatarFigureContainer;
      
      protected var _SafeStr_7207:_SafeCls_6214;
      
      protected var _SafeStr_2713:Array = [];
      
      protected var _SafeStr_2940:BitmapData;
      
      private var _defaultAction:_SafeCls_6170;
      
      private var _SafeStr_7956:_SafeCls_6170;
      
      private var _SafeStr_6837:int = 0;
      
      private var _directionOffset:int = 0;
      
      private var _SafeStr_6713:Boolean;
      
      private var _SafeStr_6664:Vector.<ISpriteDataContainer>;
      
      private var _SafeStr_7087:Boolean;
      
      private var _SafeStr_8090:Boolean = false;
      
      private var _SafeStr_7438:Boolean = false;
      
      private var _SafeStr_6889:Array;
      
      private var _SafeStr_7526:String;
      
      private var _SafeStr_6959:String;
      
      private var _fullImageCache:_SafeCls_58;
      
      protected var _SafeStr_7689:Boolean = false;
      
      private var _useFullImageCache:Boolean;
      
      private var _SafeStr_8082:int = -1;
      
      private var _SafeStr_9438:int;
      
      private var _SafeStr_8067:Array = [];
      
      private var _SafeStr_8986:int = -1;
      
      private var _SafeStr_8850:String = null;
      
      private var _SafeStr_9024:String = null;
      
      private var _SafeStr_9328:EffectAssetDownloadManager;
      
      private var _SafeStr_9185:_SafeCls_5992;
      
      public function AvatarImage(param1:AvatarStructure, param2:AssetAliasCollection, param3:AvatarFigureContainer, param4:String, param5:EffectAssetDownloadManager, param6:_SafeCls_5992)
      {
         super();
         _SafeStr_6713 = true;
         _SafeStr_9328 = param5;
         _SafeStr_6590 = param1;
         _assets = param2;
         _SafeStr_3537 = param4;
         _SafeStr_9185 = param6;
         var _loc7_:Boolean = false;
         if(_SafeStr_3537 == null)
         {
            _SafeStr_3537 = "h";
         }
         else if(_SafeStr_3537 == "h_50")
         {
            _loc7_ = true;
            _SafeStr_3537 = "sh";
         }
         if(param3 == null)
         {
            param3 = new AvatarFigureContainer("hr-893-45.hd-180-2.ch-210-66.lg-270-82.sh-300-91.wa-2007-.ri-1-");
            _SafeCls_48.log("Using default avatar figure");
         }
         _SafeStr_2519 = param3;
         _cache = new AvatarImageCache(_SafeStr_6590,this,_assets,_SafeStr_3537,_loc7_);
         setDirection("full",2);
         _SafeStr_2713 = [];
         _defaultAction = new ActiveActionData("std");
         _defaultAction.definition = _SafeStr_6590.getDefaultActionDefinition();
         _SafeStr_7956 = new ActiveActionData("lay");
         _SafeStr_7956.definition = _SafeStr_6590.getDefaultLayActionDefinition();
         resetActions();
         _fullImageCache = new _SafeCls_58();
      }
      
      public function getServerRenderData() : Array
      {
         getAvatarPartsForCamera("full");
         return _cache.getServerRenderData();
      }
      
      public function dispose() : void
      {
         if(!_SafeStr_2472)
         {
            _SafeStr_6590 = null;
            _assets = null;
            _SafeStr_6686 = null;
            _SafeStr_2519 = null;
            _SafeStr_7207 = null;
            _SafeStr_2713 = null;
            if(_SafeStr_2940)
            {
               _SafeStr_2940.dispose();
            }
            if(_cache)
            {
               _cache.dispose();
               _cache = null;
            }
            if(_fullImageCache)
            {
               for each(var _loc1_ in _fullImageCache)
               {
                  _loc1_.dispose();
               }
               _fullImageCache.dispose();
               _fullImageCache = null;
            }
            _SafeStr_2940 = null;
            _SafeStr_7315 = null;
            _SafeStr_2472 = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function getFigure() : _SafeCls_6023
      {
         return _SafeStr_2519;
      }
      
      public function getScale() : String
      {
         return _SafeStr_3537;
      }
      
      public function getPartColor(param1:String) : IPartColor
      {
         return _SafeStr_6590.getPartColor(_SafeStr_2519,param1);
      }
      
      public function setDirection(param1:String, param2:int) : void
      {
         param2 += _directionOffset;
         if(param2 < 0)
         {
            param2 = 7 + (param2 + 1);
         }
         if(param2 > 7)
         {
            param2 -= 7 + 1;
         }
         if(_SafeStr_6590.isMainAvatarSet(param1))
         {
            _SafeStr_7095 = param2;
         }
         if(param1 == "head" || param1 == "full")
         {
            if(param1 == "head" && isHeadTurnPreventedByAction())
            {
               param2 = _SafeStr_7095;
            }
            _headDirection = param2;
         }
         _cache.setDirection(param1,param2);
         _SafeStr_6713 = true;
      }
      
      public function setDirectionAngle(param1:String, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = param2 / 45;
         setDirection(param1,_loc3_);
      }
      
      public function getSprites() : Vector.<ISpriteDataContainer>
      {
         return _SafeStr_6664;
      }
      
      public function getCanvasOffsets() : Array
      {
         return _SafeStr_7315;
      }
      
      public function getLayerData(param1:ISpriteDataContainer) : _SafeCls_6150
      {
         return _SafeStr_6590.getBodyPartData(param1.animation.id,_SafeStr_6837,param1.id);
      }
      
      public function updateAnimationByFrames(param1:int = 1) : void
      {
         _SafeStr_6837 += param1;
         _SafeStr_6713 = true;
      }
      
      public function resetAnimationFrameCounter() : void
      {
         _SafeStr_6837 = 0;
         _SafeStr_6713 = true;
      }
      
      private function getFullImageCacheKey() : String
      {
         var _loc2_:int = 0;
         var _loc1_:* = null;
         var _loc3_:int = 0;
         if(!_useFullImageCache)
         {
            return null;
         }
         if(_SafeStr_6889.length == 1 && _SafeStr_7095 == _headDirection)
         {
            if(_SafeStr_6959 == "std" || _SafeStr_6959 == "lay" || _SafeStr_6959 == "sit")
            {
               _loc2_ = _SafeStr_6837 % 8;
            }
            else
            {
               _loc2_ = _SafeStr_6837 % 4;
            }
            return _SafeStr_7095 + _SafeStr_6959 + _loc2_;
         }
         if(_SafeStr_6889.length == 2)
         {
            for each(_loc1_ in _SafeStr_6889)
            {
               if(_loc1_.actionType == "fx" && (_loc1_.actionParameter == "33" || _loc1_.actionParameter == "34" || _loc1_.actionParameter == "35" || _loc1_.actionParameter == "36"))
               {
                  return _SafeStr_7095 + _SafeStr_6959 + 0;
               }
               if(_loc1_.actionType == "fx" && (_loc1_.actionParameter == "38" || _loc1_.actionParameter == "39"))
               {
                  _loc3_ = _SafeStr_6837 % 11;
                  return _SafeStr_7095 + "_" + _headDirection + _SafeStr_6959 + _loc3_;
               }
            }
         }
         return null;
      }
      
      private function getBodyParts(param1:String, param2:String, param3:int) : Array
      {
         if(param3 != _SafeStr_8986 || param2 != _SafeStr_8850 || param1 != _SafeStr_9024)
         {
            _SafeStr_8986 = param3;
            _SafeStr_8850 = param2;
            _SafeStr_9024 = param1;
            _SafeStr_8067 = _SafeStr_6590.getBodyParts(param1,param2,param3);
         }
         return _SafeStr_8067;
      }
      
      public function getAvatarPartsForCamera(param1:String) : void
      {
         var _loc4_:String = null;
         var _loc2_:AvatarImageBodyPartContainer = null;
         var _loc6_:int = 0;
         if(_SafeStr_6686 == null)
         {
            return;
         }
         var _loc5_:AvatarCanvas = _SafeStr_6590.getCanvas(_SafeStr_3537,_SafeStr_6686.definition.geometryType);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:Array = getBodyParts(param1,_SafeStr_6686.definition.geometryType,_SafeStr_7095);
         _loc6_ = _loc3_.length - 1;
         while(_loc6_ >= 0)
         {
            _loc4_ = _loc3_[_loc6_];
            _loc2_ = _cache.getImageContainer(_loc4_,_SafeStr_6837,true);
            _loc6_--;
         }
      }
      
      public function getImage(param1:String, param2:Boolean, param3:Number = 1) : BitmapData
      {
         var _loc12_:String = null;
         var _loc4_:AvatarImageBodyPartContainer = null;
         var _loc10_:BitmapData = null;
         var _loc8_:Point = null;
         var _loc11_:int = 0;
         if(!_SafeStr_6713)
         {
            return _SafeStr_2940;
         }
         if(_SafeStr_6686 == null)
         {
            return null;
         }
         if(!_SafeStr_7438)
         {
            endActionAppends();
         }
         var _loc9_:String = getFullImageCacheKey();
         if(_loc9_ != null)
         {
            if(getFullImage(_loc9_))
            {
               _SafeStr_6713 = false;
               if(param2)
               {
                  return (getFullImage(_loc9_) as BitmapData).clone();
               }
               _SafeStr_2940 = getFullImage(_loc9_) as BitmapData;
               _SafeStr_7689 = true;
               return _SafeStr_2940;
            }
         }
         var _loc6_:AvatarCanvas = _SafeStr_6590.getCanvas(_SafeStr_3537,_SafeStr_6686.definition.geometryType);
         if(_loc6_ == null)
         {
            return null;
         }
         if(_SafeStr_7689 || _SafeStr_2940 == null || (_SafeStr_2940.width != _loc6_.width || _SafeStr_2940.height != _loc6_.height))
         {
            if(_SafeStr_2940 != null && !_SafeStr_7689)
            {
               _SafeStr_2940.dispose();
            }
            _SafeStr_2940 = new BitmapData(_loc6_.width,_loc6_.height,true,0);
            _SafeStr_7689 = false;
         }
         var _loc5_:Array = getBodyParts(param1,_SafeStr_6686.definition.geometryType,_SafeStr_7095);
         _SafeStr_2940.lock();
         _SafeStr_2940.fillRect(_SafeStr_2940.rect,0);
         var _loc13_:Boolean = true;
         _loc11_ = _loc5_.length - 1;
         while(_loc11_ >= 0)
         {
            _loc12_ = _loc5_[_loc11_];
            _loc4_ = _cache.getImageContainer(_loc12_,_SafeStr_6837);
            if(_loc4_)
            {
               _loc13_ &&= _loc4_.isCacheable;
               _loc10_ = _loc4_.image;
               _loc8_ = _loc4_.regPoint.add(_loc6_.offset);
               if(_loc10_ && _loc8_)
               {
                  _loc8_ = _loc8_.add(_loc6_.regPoint);
                  _SafeStr_2940.copyPixels(_loc10_,_loc10_.rect,_loc8_,null,null,true);
               }
            }
            _loc11_--;
         }
         _SafeStr_2940.unlock();
         _SafeStr_6713 = false;
         if(_SafeStr_7207 != null)
         {
            if(_SafeStr_7207.paletteIsGrayscale)
            {
               var _loc7_:BitmapData = convertToGrayscale(_SafeStr_2940);
               if(_SafeStr_2940)
               {
                  _SafeStr_2940.dispose();
               }
               _SafeStr_2940 = null;
               _SafeStr_2940.paletteMap(_SafeStr_2940,_SafeStr_2940.rect,DEFAULT_POINT,_SafeStr_7207.reds,[],[]);
            }
            else
            {
               _SafeStr_2940.copyChannel(_SafeStr_2940,_SafeStr_2940.rect,DEFAULT_POINT,2,8);
            }
         }
         if(_loc9_ != null && _loc13_)
         {
            cacheFullImage(_loc9_,_SafeStr_2940.clone());
         }
         if(param3 != 1)
         {
            _SafeStr_2940 = _SafeCls_6169.resampleBitmapData(_SafeStr_2940,param3);
         }
         if(_SafeStr_2940 && param2)
         {
            return _SafeStr_2940.clone();
         }
         return _SafeStr_2940;
      }
      
      public function getHeadRegPoints(param1:String) : Point
      {
         var _loc2_:AvatarImageBodyPartContainer = _cache.getImageContainer("head",_SafeStr_6837);
         if(_loc2_ == null)
         {
            return new Point(0,0);
         }
         return new Point(_loc2_.regPoint.x,_loc2_.regPoint.y);
      }
      
      public function getFaceOffset(param1:String) : Point
      {
         var _loc2_:AvatarImageBodyPartContainer = _cache.getImageContainer("head",_SafeStr_6837);
         if(_loc2_ == null || _loc2_.faceOffset == null)
         {
            return new Point(0,0);
         }
         return new Point(_loc2_.faceOffset.x,_loc2_.faceOffset.y);
      }
      
      public function getCroppedImage(param1:String, param2:Number = 1) : BitmapData
      {
         var _loc11_:String = null;
         var _loc3_:AvatarImageBodyPartContainer = null;
         var _loc8_:BitmapData = null;
         var _loc7_:Point = null;
         var _loc9_:int = 0;
         if(_SafeStr_6686 == null)
         {
            return null;
         }
         if(!_SafeStr_7438)
         {
            endActionAppends();
         }
         var _loc6_:AvatarCanvas = _SafeStr_6590.getCanvas(_SafeStr_3537,_SafeStr_6686.definition.geometryType);
         if(_loc6_ == null)
         {
            return null;
         }
         var _loc4_:BitmapData = new BitmapData(_loc6_.width,_loc6_.height,true,16777215);
         var _loc5_:Array = _SafeStr_6590.getBodyParts(param1,_SafeStr_6686.definition.geometryType,_SafeStr_7095);
         var _loc10_:Rectangle = null;
         var _loc13_:Rectangle = new Rectangle();
         _loc9_ = _loc5_.length - 1;
         while(_loc9_ >= 0)
         {
            _loc11_ = _loc5_[_loc9_];
            _loc3_ = _cache.getImageContainer(_loc11_,_SafeStr_6837);
            if(_loc3_ != null)
            {
               _loc8_ = _loc3_.image;
               if(_loc8_ == null)
               {
                  _loc4_.dispose();
                  return null;
               }
               _loc7_ = _loc3_.regPoint;
               _loc4_.copyPixels(_loc8_,_loc8_.rect,_loc7_,null,null,true);
               _loc13_.x = _loc7_.x;
               _loc13_.y = _loc7_.y;
               _loc13_.width = _loc8_.width;
               _loc13_.height = _loc8_.height;
               if(_loc10_ == null)
               {
                  _loc10_ = _loc13_.clone();
               }
               else
               {
                  _loc10_ = _loc10_.union(_loc13_);
               }
            }
            _loc9_--;
         }
         if(_loc10_ == null)
         {
            _loc10_ = new Rectangle(0,0,1,1);
         }
         var _loc12_:BitmapData = new BitmapData(_loc10_.width,_loc10_.height,true,16777215);
         _loc12_.copyPixels(_loc4_,_loc10_,DEFAULT_POINT,null,null,true);
         _loc4_.dispose();
         if(param2 != 1)
         {
            _loc12_ = _SafeCls_6169.resampleBitmapData(_loc12_,param2);
         }
         return _loc12_;
      }
      
      protected function getFullImage(param1:String) : BitmapData
      {
         return _fullImageCache[param1];
      }
      
      protected function cacheFullImage(param1:String, param2:BitmapData) : void
      {
         if(_fullImageCache.getValue(param1))
         {
            (_fullImageCache.getValue(param1) as BitmapData).dispose();
            _fullImageCache.remove(param1);
         }
         _fullImageCache[param1] = param2;
      }
      
      public function getAsset(param1:String) : BitmapDataAsset
      {
         return _assets.getAssetByName(param1) as BitmapDataAsset;
      }
      
      public function getDirection() : int
      {
         return _SafeStr_7095;
      }
      
      public function initActionAppends() : void
      {
         _SafeStr_2713 = [];
         _SafeStr_7438 = false;
         _SafeStr_6959 = "";
         _useFullImageCache = false;
      }
      
      public function endActionAppends() : void
      {
         var _loc1_:* = null;
         if(sortActions())
         {
            for each(_loc1_ in _SafeStr_6889)
            {
               if(_loc1_.actionType == "fx")
               {
                  if(!_SafeStr_9328.isReady(parseInt(_loc1_.actionParameter)))
                  {
                     _SafeStr_9328.loadEffectData(parseInt(_loc1_.actionParameter),this);
                  }
               }
            }
            resetActions();
            setActionsToParts();
         }
      }
      
      public function appendAction(param1:String, ... rest) : Boolean
      {
         _SafeStr_7438 = false;
         if(rest != null && rest.length > 0)
         {
            var _loc3_:String = rest[0];
         }
         loop0:
         switch(param1)
         {
            case "posture":
               switch(null)
               {
                  case "lay":
                     if(_SafeStr_7095 == 0)
                     {
                        setDirection("full",4);
                        break;
                     }
                     setDirection("full",2);
                     break;
                  case "mv":
                  case "std":
                  case "sit":
                     break;
                  case "swim":
                  case "float":
                  case "swrun":
                  case "swdiefront":
                  case "swdieback":
                  case "swpick":
                  case "swthrow":
                     _useFullImageCache = false;
                     addActionData(null);
                     break loop0;
                  default:
                     errorThis("appendAction() >> UNKNOWN POSTURE TYPE: " + null);
                     break loop0;
               }
               _useFullImageCache = true;
               addActionData(null);
               break;
            case "gest":
               switch(null)
               {
                  case "agr":
                  case "sad":
                  case "sml":
                  case "srp":
                     addActionData(null);
                     break;
                  default:
                     errorThis("appendAction() >> UNKNOWN GESTURE TYPE: " + null);
               }
               break;
            case "fx":
            case "dance":
            case "talk":
            case "wave":
            case "Sleep":
            case "sign":
            case "respect":
            case "blow":
            case "laugh":
            case "cry":
            case "idle":
            case "sbollie":
            case "sb360":
            case "ridejump":
               addActionData(param1,null);
               break;
            case "cri":
            case "usei":
               var _loc4_:ActionDefinition = _SafeStr_6590.getActionDefinitionWithState(param1);
               if(_loc4_ != null)
               {
                  logThis("appendAction:" + [null,"->",null.getParameterValue(null)]);
                  _loc3_ = null.getParameterValue(null);
               }
               addActionData(param1,null);
               break;
            default:
               errorThis("appendAction() >> UNKNOWN ACTION TYPE: " + param1);
         }
         return true;
      }
      
      protected function addActionData(param1:String, param2:String = "") : void
      {
         var _loc4_:ActiveActionData = null;
         var _loc3_:int = 0;
         if(_SafeStr_2713 == null)
         {
            _SafeStr_2713 = [];
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2713.length)
         {
            _loc4_ = _SafeStr_2713[_loc3_];
            if(_loc4_.actionType == param1 && _loc4_.actionParameter == param2)
            {
               return;
            }
            _loc3_++;
         }
         _SafeStr_2713.push(new ActiveActionData(param1,param2,_SafeStr_6837));
      }
      
      public function isAnimating() : Boolean
      {
         return _SafeStr_7087 || _SafeStr_9438 > 1;
      }
      
      private function resetActions() : Boolean
      {
         _SafeStr_8090 = false;
         _SafeStr_7087 = false;
         _SafeStr_6664 = new Vector.<ISpriteDataContainer>(0);
         _SafeStr_7207 = null;
         _directionOffset = 0;
         _SafeStr_6590.removeDynamicItems(this);
         _SafeStr_6686 = _defaultAction;
         _SafeStr_6686.definition = _defaultAction.definition;
         resetBodyPartCache(_defaultAction);
         return true;
      }
      
      private function isHeadTurnPreventedByAction() : Boolean
      {
         var _loc2_:_SafeCls_6207 = null;
         var _loc1_:* = null;
         if(_SafeStr_6889 == null)
         {
            return false;
         }
         for each(_loc1_ in _SafeStr_6889)
         {
            _loc2_ = _SafeStr_6590.getActionDefinitionWithState(_loc1_.actionType);
            if(!(_loc1_.actionType == "Sleep" && _SafeStr_6686 && _SafeStr_6686.actionType != "lay"))
            {
               if(_loc2_ != null && _loc2_.getPreventHeadTurn(_loc1_.actionParameter))
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function sortActions() : Boolean
      {
         _SafeStr_6959 = "";
         _SafeStr_6889 = _SafeStr_6590.sortActions(_SafeStr_2713);
         _SafeStr_9438 = _SafeStr_6590.maxFrames(_SafeStr_6889);
         if(_SafeStr_6889 == null)
         {
            _SafeStr_7315 = new Array(0,0,0);
            if(_SafeStr_7526 != "")
            {
               var _loc3_:Boolean = true;
               _SafeStr_7526 = "";
            }
         }
         else
         {
            _SafeStr_7315 = _SafeStr_6590.getCanvasOffsets(_SafeStr_6889,_SafeStr_3537,_SafeStr_7095);
            for each(var _loc4_ in _SafeStr_6889)
            {
               _SafeStr_6959 += null.actionType + null.actionParameter;
               if(null.actionType == "fx")
               {
                  var _loc2_:int = parseInt(null.actionParameter);
                  if(_SafeStr_8082 != 0)
                  {
                     var _loc5_:Boolean = true;
                  }
                  _SafeStr_8082 = 0;
                  var _loc1_:Boolean = true;
               }
            }
            if(_SafeStr_8082 > -1)
            {
               _loc5_ = true;
            }
            _SafeStr_8082 = -1;
            if(_SafeStr_7526 != _SafeStr_6959)
            {
               _loc3_ = true;
               _SafeStr_7526 = _SafeStr_6959;
            }
         }
         _SafeStr_7438 = true;
         return false;
      }
      
      private function setActionsToParts() : void
      {
         var _loc2_:* = null;
         var _loc6_:Animation = null;
         var _loc1_:Array = null;
         var _loc4_:* = null;
         if(_SafeStr_6889 == null)
         {
            return;
         }
         var _loc3_:int = getTimer();
         var _loc7_:Array = [];
         for each(_loc2_ in _SafeStr_6889)
         {
            _loc7_.push(_loc2_.actionType);
         }
         for each(_loc2_ in _SafeStr_6889)
         {
            if(_loc2_ && _loc2_.definition && _loc2_.definition.isAnimation)
            {
               _loc6_ = _SafeStr_6590.getAnimation(_loc2_.definition.state + "." + _loc2_.actionParameter);
               if(_loc6_ && _loc6_.hasOverriddenActions())
               {
                  _loc1_ = _loc6_.overriddenActionNames();
                  if(_loc1_)
                  {
                     for each(_loc4_ in _loc1_)
                     {
                        if(_loc7_.indexOf(_loc4_) >= 0)
                        {
                           _loc2_.overridingAction = _loc6_.overridingAction(_loc4_);
                        }
                     }
                  }
               }
               if(_loc6_ && _loc6_.resetOnToggle)
               {
                  _SafeStr_8090 = true;
               }
            }
         }
         for each(_loc2_ in _SafeStr_6889)
         {
            if(!(!_loc2_ || !_loc2_.definition))
            {
               if(_loc2_.definition.isAnimation && _loc2_.actionParameter == "")
               {
                  _loc2_.actionParameter = "1";
               }
               setActionToParts(_loc2_,_loc3_);
               if(_loc2_.definition.isAnimation)
               {
                  _SafeStr_7087 = _loc2_.definition.isAnimated(_loc2_.actionParameter);
                  _loc6_ = _SafeStr_6590.getAnimation(_loc2_.definition.state + "." + _loc2_.actionParameter);
                  if(_loc6_ != null)
                  {
                     var _loc5_:Vector.<ISpriteDataContainer> = _loc6_.spriteData;
                     if(_loc5_)
                     {
                        _SafeStr_6664 = _SafeStr_6664.concat(undefined);
                     }
                     if(_loc6_.hasDirectionData())
                     {
                        _directionOffset = _loc6_.directionData.offset;
                     }
                     if(_loc6_.hasAvatarData())
                     {
                        _SafeStr_7207 = _loc6_.avatarData;
                     }
                  }
               }
            }
         }
      }
      
      private function setActionToParts(param1:_SafeCls_6170, param2:int) : void
      {
         if(param1 == null || param1.definition == null)
         {
            return;
         }
         if(param1.definition.assetPartDefinition == "")
         {
            return;
         }
         if(param1.definition.isMain)
         {
            _SafeStr_6686 = param1;
            _cache.setGeometryType(param1.definition.geometryType);
         }
         _cache.setAction(param1,param2);
         _SafeStr_6713 = true;
      }
      
      private function resetBodyPartCache(param1:_SafeCls_6170) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.definition.assetPartDefinition == "")
         {
            return;
         }
         if(param1.definition.isMain)
         {
            _SafeStr_6686 = param1;
            _cache.setGeometryType(param1.definition.geometryType);
         }
         _cache.resetBodyPartCache(param1);
         _SafeStr_6713 = true;
      }
      
      public function get avatarSpriteData() : _SafeCls_6214
      {
         return _SafeStr_7207;
      }
      
      private function convertToGrayscale(param1:BitmapData, param2:String = "CHANNELS_EQUAL") : BitmapData
      {
         var _loc5_:Number = 0.33;
         var _loc8_:Number = 0.33;
         var _loc6_:Number = 0.33;
         switch(param2)
         {
            case "CHANNELS_UNIQUE":
               _loc5_ = 0.3;
               _loc8_ = 0.59;
               _loc6_ = 0.11;
               break;
            case "CHANNELS_RED":
               _loc5_ = 1;
               _loc8_ = 0;
               _loc6_ = 0;
               break;
            case "CHANNELS_GREEN":
               _loc5_ = 0;
               _loc8_ = 1;
               _loc6_ = 0;
               break;
            case "CHANNELS_BLUE":
               _loc5_ = 0;
               _loc8_ = 0;
               _loc6_ = 1;
               break;
            case "CHANNELS_DESATURATED":
               _loc5_ = 0.3086;
               _loc8_ = 0.6094;
               _loc6_ = 0.082;
         }
         var _loc7_:Array = [_loc5_,_loc8_,_loc6_,0,0,_loc5_,_loc8_,_loc6_,0,0,_loc5_,_loc8_,_loc6_,0,0,0,0,0,1,0];
         var _loc3_:ColorMatrixFilter = new ColorMatrixFilter(_loc7_);
         var _loc9_:BitmapData = new BitmapData(param1.width,param1.height,param1.transparent,4294967295);
         _loc9_.copyPixels(param1,param1.rect,DEFAULT_POINT,null,null,false);
         _loc9_.applyFilter(_loc9_,_loc9_.rect,DEFAULT_POINT,_loc3_);
         return _loc9_;
      }
      
      private function errorThis(param1:String) : void
      {
      }
      
      private function logThis(param1:String) : void
      {
      }
      
      public function isPlaceholder() : Boolean
      {
         return false;
      }
      
      public function forceActionUpdate() : void
      {
         _SafeStr_7526 = "";
      }
      
      public function get animationHasResetOnToggle() : Boolean
      {
         return _SafeStr_8090;
      }
      
      public function get mainAction() : String
      {
         return _SafeStr_6686.actionType;
      }
      
      public function disposeInactiveActionCache() : void
      {
         if(_cache)
         {
            _cache.disposeInactiveActions();
         }
      }
      
      public function avatarEffectReady(param1:int) : void
      {
         if(param1 == _SafeStr_8082)
         {
            resetActions();
            setActionsToParts();
            _SafeStr_8090 = true;
            _SafeStr_6713 = true;
            if(_SafeStr_9185)
            {
               _SafeStr_9185.avatarEffectReady(param1);
            }
         }
      }
      
      public function resetCache() : void
      {
         if(_cache != null)
         {
            _cache.reset();
         }
         if(_fullImageCache)
         {
            for each(var _loc1_ in _fullImageCache)
            {
               _loc1_.dispose();
            }
            _fullImageCache.dispose();
            _fullImageCache = new _SafeCls_58();
         }
         _SafeStr_8067 = [];
         _SafeStr_8986 = -1;
         _SafeStr_8850 = null;
         _SafeStr_9024 = null;
         _SafeStr_7526 = "";
         _SafeStr_7438 = false;
         _SafeStr_6713 = true;
         _SafeStr_7689 = false;
         if(_SafeStr_2940)
         {
            _SafeStr_2940.dispose();
            _SafeStr_2940 = null;
         }
         _SafeStr_6837 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5992 = "_-D1S"
 * @identifier _SafeCls_6023 = "_-c17"
 * @identifier _SafeCls_6150 = "_-Cs"
 * @identifier _SafeCls_6169 = "_-y1w"
 * @identifier _SafeCls_6170 = "_-OV"
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeCls_6214 = "_-Qw"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2713 = "_-G2Z"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_6590 = "_-I1n"
 * @identifier _SafeStr_6664 = "_-62R"
 * @identifier _SafeStr_6686 = "_-k1P"
 * @identifier _SafeStr_6713 = "_-st"
 * @identifier _SafeStr_6837 = "_-Dn"
 * @identifier _SafeStr_6889 = "_-XX"
 * @identifier _SafeStr_6959 = "_-e1q"
 * @identifier _SafeStr_7087 = "_-A26"
 * @identifier _SafeStr_7095 = "_-F8"
 * @identifier _SafeStr_7207 = "_-E1O"
 * @identifier _SafeStr_7315 = "_-227"
 * @identifier _SafeStr_7438 = "_-C1x"
 * @identifier _SafeStr_7526 = "_-G2T"
 * @identifier _SafeStr_7689 = "_-Y1i"
 * @identifier _SafeStr_7956 = "_-D1"
 * @identifier _SafeStr_8067 = "_-w1m"
 * @identifier _SafeStr_8082 = "_-31W"
 * @identifier _SafeStr_8090 = "_-22W"
 * @identifier _SafeStr_8850 = "_-81K"
 * @identifier _SafeStr_8986 = "_-q1p"
 * @identifier _SafeStr_9024 = "_-J2X"
 * @identifier _SafeStr_9185 = "_-G1K"
 * @identifier _SafeStr_9328 = "_-U1W"
 * @identifier _SafeStr_9438 = "_-GG"
 */
