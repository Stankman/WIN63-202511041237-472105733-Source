package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.habbo.utils.StringBuffer;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   
   public class FurnitureVisualization extends RoomObjectSpriteVisualization
   {
      
      private static var _SafeStr_7803:StringBuffer;
      
      private static var _SafeStr_6963:Array;
      
      protected static const Z_MULTIPLIER:Number = Math.sqrt(0.5);
      
      private const _SafeStr_10311:int = 41;
      
      private var _lastUpdateTime:int = -1000;
      
      private var _SafeStr_3136:int;
      
      private var _SafeStr_9975:Number = NaN;
      
      private var _selectedColor:int = -1;
      
      protected var _SafeStr_7861:Number = 1;
      
      private var _SafeStr_8779:String = null;
      
      private var _SafeStr_9110:Boolean = false;
      
      private var _SafeStr_2158:FurnitureVisualizationData = null;
      
      private var _SafeStr_2391:String = "";
      
      private var _SafeStr_2859:Array = [];
      
      private var _assetNamesFrame:Array = [];
      
      private var _SafeStr_10043:Number = 0;
      
      private var _SafeStr_9276:int = -1;
      
      private var _SafeStr_9977:int = -1;
      
      private var _SafeStr_7117:Array = [];
      
      private var _SafeStr_6977:Array = [];
      
      private var _spriteColors:Array = [];
      
      private var _SafeStr_7129:Array = [];
      
      private var _SafeStr_7065:Array = [];
      
      private var _SafeStr_7099:Array = [];
      
      private var _SafeStr_7042:Array = [];
      
      private var _SafeStr_7083:Array = [];
      
      protected var _SafeStr_7999:Boolean = true;
      
      protected var _SafeStr_7385:int = 0;
      
      protected var _SafeStr_8704:int = -1;
      
      private var _updatedLayers:int = 0;
      
      private var _SafeStr_10085:Number = 0;
      
      private var _SafeStr_9134:Boolean = false;
      
      private var _SafeStr_8748:Boolean = false;
      
      private var _filters:Array = null;
      
      private var _SafeStr_9011:Boolean = false;
      
      public function FurnitureVisualization()
      {
         super();
         reset();
         if(!_SafeStr_7803)
         {
            _SafeStr_7803 = new StringBuffer();
            _SafeStr_6963 = [];
            _SafeStr_6963[0] = null;
            _SafeStr_6963[1] = "_";
            _SafeStr_6963[2] = null;
            _SafeStr_6963[3] = "_";
            _SafeStr_6963[4] = null;
            _SafeStr_6963[5] = "_";
            _SafeStr_6963[6] = null;
            _SafeStr_6963[7] = "_";
         }
      }
      
      protected function set direction(param1:int) : void
      {
         _SafeStr_3136 = param1;
      }
      
      protected function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      protected function get type() : String
      {
         return _SafeStr_2391;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_2158 = null;
         _SafeStr_2859 = null;
         _assetNamesFrame = null;
         _SafeStr_7117 = null;
         _SafeStr_6977 = null;
         _spriteColors = null;
         _SafeStr_7129 = null;
         _SafeStr_7065 = null;
         _SafeStr_7099 = null;
         _SafeStr_7042 = null;
         _SafeStr_7083 = null;
         _filters = null;
      }
      
      override protected function reset() : void
      {
         super.reset();
         direction = -1;
         _SafeStr_2158 = null;
         _SafeStr_2859 = _SafeStr_2859.length > 0 ? [] : _SafeStr_2859;
         _assetNamesFrame = _assetNamesFrame.length > 0 ? [] : _assetNamesFrame;
         _SafeStr_7117 = _SafeStr_7117.length > 0 ? [] : _SafeStr_7117;
         _SafeStr_6977 = _SafeStr_6977.length > 0 ? [] : _SafeStr_6977;
         _spriteColors = _spriteColors.length > 0 ? [] : _spriteColors;
         _SafeStr_7129 = _SafeStr_7129.length > 0 ? [] : _SafeStr_7129;
         _SafeStr_7065 = _SafeStr_7065.length > 0 ? [] : _SafeStr_7065;
         _SafeStr_7099 = _SafeStr_7099.length > 0 ? [] : _SafeStr_7099;
         _SafeStr_7042 = _SafeStr_7042.length > 0 ? [] : _SafeStr_7042;
         _SafeStr_7083 = _SafeStr_7083.length > 0 ? [] : _SafeStr_7083;
         clearSprites();
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         reset();
         if(param1 == null || !(param1 is FurnitureVisualizationData))
         {
            return false;
         }
         _SafeStr_2158 = param1 as FurnitureVisualizationData;
         _SafeStr_2391 = _SafeStr_2158.getType();
         return true;
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param2 < _lastUpdateTime + 41)
         {
            return;
         }
         _lastUpdateTime += 41;
         if(_lastUpdateTime + 41 < param2)
         {
            _lastUpdateTime = param2 - 41;
         }
         var _loc5_:Boolean = false;
         var _loc6_:Number = param1.scale;
         if(updateObject(_loc6_,param1.direction.x))
         {
            _loc5_ = true;
         }
         if(updateModel(_loc6_))
         {
            _loc5_ = true;
         }
         if(_SafeStr_8748)
         {
            _loc5_ = true;
            _SafeStr_8748 = false;
         }
         if(_SafeStr_9011)
         {
            _loc5_ = true;
            _SafeStr_9011 = false;
         }
         var _loc7_:* = 0;
         if(param4)
         {
            _updatedLayers |= updateAnimation(_loc6_);
         }
         else
         {
            _loc7_ = updateAnimation(_loc6_) | _updatedLayers;
            _updatedLayers = 0;
         }
         if(_loc5_ || _loc7_ != 0)
         {
            updateSprites(_loc6_,_loc5_,_loc7_);
            _SafeStr_6676 = _loc6_;
            increaseUpdateId();
         }
      }
      
      protected function updateSprites(param1:int, param2:Boolean, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         if(_SafeStr_7385 != spriteCount)
         {
            createSprites(_SafeStr_7385);
         }
         if(param2)
         {
            _loc5_ = spriteCount - 1;
            while(_loc5_ >= 0)
            {
               updateSprite(param1,_loc5_);
               _loc5_--;
            }
         }
         else
         {
            _loc4_ = 0;
            while(param3 > 0)
            {
               if(param3 & 1)
               {
                  updateSprite(param1,_loc4_);
               }
               param3 = ++param3 >> 1;
            }
         }
         _SafeStr_7999 = false;
      }
      
      protected function updateSprite(param1:int, param2:int) : void
      {
         var _loc7_:IGraphicAsset = null;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:String = getSpriteAssetName(param1,param2);
         var _loc6_:IRoomObjectSprite = getSprite(param2);
         if(_loc6_ != null && _loc5_ != null)
         {
            _loc7_ = getAsset(_loc5_,param2);
            if(_loc7_ != null && _loc7_.asset != null)
            {
               _loc6_.visible = true;
               _loc6_.objectType = _SafeStr_2391;
               _loc6_.asset = _loc7_.asset.content as BitmapData;
               if(_loc7_.asset.content == null)
               {
                  _SafeStr_6733 = _SafeStr_6733 + 1;
               }
               _loc6_.flipH = _loc7_.flipH;
               _loc6_.flipV = _loc7_.flipV;
               _loc6_.direction = _SafeStr_3136;
               _loc3_ = 0;
               if(param2 != _SafeStr_8704)
               {
                  _loc6_.tag = getSpriteTag(param1,_SafeStr_3136,param2);
                  _loc6_.alpha = getSpriteAlpha(param1,_SafeStr_3136,param2);
                  _loc6_.color = getSpriteColor(param1,param2,_selectedColor);
                  _loc6_.offsetX = _loc7_.offsetX + getSpriteXOffset(param1,_SafeStr_3136,param2);
                  _loc6_.offsetY = _loc7_.offsetY + getSpriteYOffset(param1,_SafeStr_3136,param2);
                  _loc6_.alphaTolerance = getSpriteMouseCapture(param1,_SafeStr_3136,param2) ? 128 : 256;
                  _loc6_.blendMode = getBlendMode(getSpriteInk(param1,_SafeStr_3136,param2));
                  _loc3_ = getSpriteZOffset(param1,_SafeStr_3136,param2);
                  _loc3_ -= param2 * 0.001;
               }
               else
               {
                  _loc6_.offsetX = _loc7_.offsetX;
                  _loc6_.offsetY = _loc7_.offsetY + getSpriteYOffset(param1,_SafeStr_3136,param2);
                  _loc4_ = 48;
                  _loc4_ = _loc4_ * _SafeStr_7861;
                  _loc6_.alpha = _loc4_;
                  _loc6_.alphaTolerance = 256;
                  _loc3_ = 1;
               }
               if(_SafeStr_9134)
               {
                  _loc6_.alpha *= 0.2;
               }
               _loc3_ *= Z_MULTIPLIER;
               _loc6_.relativeDepth = _loc3_;
               _loc6_.assetName = _loc7_.assetName;
               _loc6_.libraryAssetName = getLibraryAssetNameForSprite(_loc7_,_loc6_);
               _loc6_.assetPosture = getPostureForAssetFile(param1,_loc7_.libraryAssetName);
               _loc6_.clickHandling = _SafeStr_9110;
               if(_loc6_.blendMode != "add")
               {
                  _loc6_.filters = _filters;
               }
            }
            else
            {
               resetSprite(_loc6_,param2);
            }
         }
         else if(_loc6_ != null)
         {
            resetSprite(_loc6_,param2);
         }
      }
      
      protected function getLibraryAssetNameForSprite(param1:IGraphicAsset, param2:IRoomObjectSprite) : String
      {
         return param1.libraryAssetName;
      }
      
      private function resetSprite(param1:IRoomObjectSprite, param2:int) : void
      {
         param1.asset = null;
         param1.assetName = "";
         param1.assetPosture = null;
         param1.alpha = 0;
         param1.tag = "";
         param1.flipH = false;
         param1.flipV = false;
         param1.offsetX = 0;
         param1.offsetY = 0;
         param1.relativeDepth = 0;
         param1.clickHandling = false;
         if(_SafeStr_7999)
         {
            delete _SafeStr_6977[param2];
         }
      }
      
      protected function getBlendMode(param1:int) : String
      {
         var _loc2_:String = "normal";
         switch(param1)
         {
            case 1:
               _loc2_ = "add";
               break;
            case 2:
               _loc2_ = "subtract";
               break;
            case 3:
               _loc2_ = "darken";
               break;
            case 4:
               _loc2_ = "difference";
               break;
            case 5:
               _loc2_ = "multiply";
               break;
            case 6:
               _loc2_ = "invert";
               break;
            case 7:
               _loc2_ = "screen";
         }
         return _loc2_;
      }
      
      protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc3_:IRoomObject = object;
         if(_loc3_ == null)
         {
            return false;
         }
         if(_SafeStr_7911 != _loc3_.getUpdateID() || param1 != _SafeStr_6676 || param2 != _SafeStr_9975)
         {
            _loc4_ = _loc3_.getDirection().x - (param2 + 135);
            _loc4_ = (_loc4_ % 360 + 360) % 360;
            if(_SafeStr_2158 != null)
            {
               direction = _loc5_ = _SafeStr_2158.getDirectionValue(param1,_loc4_);
            }
            _SafeStr_7911 = _loc3_.getUpdateID();
            _SafeStr_9975 = param2;
            _SafeStr_6676 = param1;
            updateAssetAndSpriteCache(param1,_SafeStr_3136);
            return true;
         }
         return false;
      }
      
      protected function updateModel(param1:Number) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc2_:IRoomObject = object;
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc3_:IRoomObjectModel = _loc2_.getModel();
         if(_loc3_ == null)
         {
            return false;
         }
         if(_SafeStr_6733 != _loc3_.getUpdateID())
         {
            _selectedColor = _loc3_.getNumber("furniture_color");
            _loc4_ = Number(_loc3_.getNumber("furniture_alpha_multiplier"));
            if(isNaN(_loc4_))
            {
               _loc4_ = 1;
            }
            if(_loc4_ != _SafeStr_7861)
            {
               _SafeStr_7861 = _loc4_;
               _SafeStr_7999 = true;
            }
            _SafeStr_8779 = getAdClickUrl(_loc3_);
            _SafeStr_9110 = _SafeStr_8779 != null && _SafeStr_8779 != "" && _SafeStr_8779.indexOf("http") == 0;
            _SafeStr_10085 = _loc3_.getNumber("furniture_lift_amount");
            _SafeStr_6733 = _loc3_.getUpdateID();
            return true;
         }
         return false;
      }
      
      protected function getAdClickUrl(param1:IRoomObjectModel) : String
      {
         return param1.getString("furniture_ad_url");
      }
      
      protected function updateAnimation(param1:Number) : int
      {
         return 0;
      }
      
      private function updateAssetAndSpriteCache(param1:Number, param2:int) : void
      {
         if(_SafeStr_9977 != param2 || _SafeStr_10043 != param1)
         {
            _SafeStr_2859 = [];
            _assetNamesFrame = [];
            _SafeStr_7117 = [];
            _SafeStr_6977 = [];
            _spriteColors = [];
            _SafeStr_7129 = [];
            _SafeStr_7065 = [];
            _SafeStr_7099 = [];
            _SafeStr_7042 = [];
            _SafeStr_7083 = [];
            _SafeStr_9977 = param2;
            _SafeStr_10043 = param1;
            _SafeStr_9276 = getSize(param1);
            updateLayerCount(_SafeStr_2158.getLayerCount(param1) + getAdditionalSpriteCount());
         }
      }
      
      protected function updateLayerCount(param1:int) : void
      {
         _SafeStr_7385 = param1;
         _SafeStr_8704 = _SafeStr_7385 - getAdditionalSpriteCount();
      }
      
      protected function getAdditionalSpriteCount() : int
      {
         return 1;
      }
      
      protected function getFrameNumber(param1:int, param2:int) : int
      {
         return 0;
      }
      
      protected function getPostureForAssetFile(param1:int, param2:String) : String
      {
         return null;
      }
      
      protected function getAsset(param1:String, param2:int = -1) : IGraphicAsset
      {
         if(assetCollection != null)
         {
            var _loc3_:IGraphicAsset = assetCollection.getAsset(param1);
            return null;
         }
         return null;
      }
      
      protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         if(_SafeStr_2158 == null || param2 >= FurnitureVisualizationData.LAYER_NAMES.length)
         {
            return "";
         }
         var _loc4_:String = _SafeStr_2859[param2];
         var _loc3_:* = Boolean(_assetNamesFrame[param2]);
         if(_loc4_ == null || _loc4_.length == 0)
         {
            _loc4_ = getSpriteAssetNameWithoutFrame(param1,param2,true);
            _loc3_ = _SafeStr_9276 != 1;
         }
         if(_loc3_)
         {
            _loc4_ += getFrameNumber(param1,param2);
         }
         return _loc4_;
      }
      
      protected function getSpriteAssetNameWithoutFrame(param1:int, param2:int, param3:Boolean) : String
      {
         var _loc7_:String = null;
         var _loc4_:int = param3 ? _SafeStr_9276 : getSize(param1);
         var _loc5_:* = _loc4_ == 1;
         if(param2 != _SafeStr_8704)
         {
            _loc7_ = FurnitureVisualizationData.LAYER_NAMES[param2];
         }
         else
         {
            _loc7_ = "sd";
         }
         if(_loc5_)
         {
            return _SafeStr_2391 + "_icon_" + _loc7_;
         }
         _SafeStr_6963[0] = _SafeStr_2391;
         _SafeStr_6963[2] = _loc4_;
         _SafeStr_6963[4] = _loc7_;
         _SafeStr_6963[6] = _SafeStr_3136;
         _SafeStr_7803.length = 0;
         _SafeStr_7803.appendStringArray(_SafeStr_6963);
         var _loc6_:String = _SafeStr_7803.toString();
         if(param3)
         {
            _SafeStr_2859[param2] = _loc6_;
            _assetNamesFrame[param2] = !_loc5_;
         }
         return _loc6_;
      }
      
      protected function getSpriteTag(param1:int, param2:int, param3:int) : String
      {
         if(_SafeStr_7117[param3] != null)
         {
            return _SafeStr_7117[param3];
         }
         if(_SafeStr_2158 == null)
         {
            return "";
         }
         var _loc4_:String = _SafeStr_2158.getTag(param1,param2,param3);
         _SafeStr_7117[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteAlpha(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_6977[param3] != null && !_SafeStr_7999)
         {
            return _SafeStr_6977[param3];
         }
         if(_SafeStr_2158 == null)
         {
            return 255;
         }
         var _loc4_:int = _SafeStr_2158.getAlpha(param1,param2,param3);
         _loc4_ = _loc4_ * _SafeStr_7861;
         _SafeStr_6977[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteColor(param1:int, param2:int, param3:int) : int
      {
         if(_spriteColors[param2] != null)
         {
            return _spriteColors[param2];
         }
         if(_SafeStr_2158 == null)
         {
            return 16777215;
         }
         var _loc4_:int = _SafeStr_2158.getColor(param1,param2,param3);
         _spriteColors[param2] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_7129[param3] != null)
         {
            return _SafeStr_7129[param3];
         }
         if(_SafeStr_2158 == null)
         {
            return 0;
         }
         var _loc4_:int = _SafeStr_2158.getXOffset(param1,param2,param3);
         _SafeStr_7129[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         if(param3 != _SafeStr_8704)
         {
            if(_SafeStr_7065[param3] != null)
            {
               return _SafeStr_7065[param3];
            }
            if(_SafeStr_2158 != null)
            {
               var _loc4_:int = _SafeStr_2158.getYOffset(param1,param2,param3);
               _SafeStr_7065[param3] = 0;
               return 0;
            }
            return 0;
         }
         return Math.ceil(_SafeStr_10085 * (param1 / 2));
      }
      
      protected function getSpriteMouseCapture(param1:int, param2:int, param3:int) : Boolean
      {
         if(_SafeStr_7042[param3] != null)
         {
            return _SafeStr_7042[param3];
         }
         if(_SafeStr_2158 == null)
         {
            return true;
         }
         var _loc4_:* = !_SafeStr_2158.getIgnoreMouse(param1,param2,param3);
         _SafeStr_7042[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteInk(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_7083[param3] != null)
         {
            return _SafeStr_7083[param3];
         }
         if(_SafeStr_2158 == null)
         {
            return 0;
         }
         var _loc4_:int = _SafeStr_2158.getInk(param1,param2,param3);
         _SafeStr_7083[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteZOffset(param1:int, param2:int, param3:int) : Number
      {
         if(_SafeStr_7099[param3] != null)
         {
            return _SafeStr_7099[param3];
         }
         if(_SafeStr_2158 == null)
         {
            return 0;
         }
         var _loc4_:Number = _SafeStr_2158.getZOffset(param1,param2,param3);
         _SafeStr_7099[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSize(param1:int) : int
      {
         if(_SafeStr_2158 != null)
         {
            return _SafeStr_2158.getSize(param1);
         }
         return param1;
      }
      
      protected function get data() : FurnitureVisualizationData
      {
         return _SafeStr_2158;
      }
      
      public function set lookThrough(param1:Boolean) : *
      {
         if(_SafeStr_9134 != param1)
         {
            _SafeStr_8748 = true;
            _SafeStr_9134 = param1;
         }
      }
      
      public function set filters(param1:Array) : *
      {
         _filters = param1;
         _SafeStr_9011 = true;
      }
      
      public function get filters() : Array
      {
         return _filters;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2859 = "_-J1F"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_6676 = "_-s3"
 * @identifier _SafeStr_6733 = "_-VR"
 * @identifier _SafeStr_6963 = "_-F1E"
 * @identifier _SafeStr_6977 = "_-G2G"
 * @identifier _SafeStr_7042 = "_-7u"
 * @identifier _SafeStr_7065 = "_-jW"
 * @identifier _SafeStr_7083 = "_-C2h"
 * @identifier _SafeStr_7099 = "_-R1X"
 * @identifier _SafeStr_7117 = "_-1b"
 * @identifier _SafeStr_7129 = "_-E2d"
 * @identifier _SafeStr_7385 = "_-lz"
 * @identifier _SafeStr_7803 = "_-HT"
 * @identifier _SafeStr_7861 = "_-715"
 * @identifier _SafeStr_7911 = "_-d1k"
 * @identifier _SafeStr_7999 = "_-wn"
 * @identifier _SafeStr_8704 = "_-T1N"
 * @identifier _SafeStr_8748 = "_-71b"
 * @identifier _SafeStr_8779 = "_-uu"
 * @identifier _SafeStr_9011 = "_-f1x"
 * @identifier _SafeStr_9110 = "_-P1e"
 * @identifier _SafeStr_9134 = "_-j1v"
 * @identifier _SafeStr_9276 = "_-L22"
 * @identifier _SafeStr_9975 = "_-l8"
 * @identifier _SafeStr_9977 = "_-023"
 * @identifier _SafeStr_10043 = "_-dO"
 * @identifier _SafeStr_10085 = "_-7J"
 * @identifier _SafeStr_10311 = "_-O0"
 */
