package com.sulake.habbo.avatar.common
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.avatar._SafeCls_6023;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6039;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6246;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class AvatarEditorGridPartItem implements _SafeCls_4502
   {
      
      private static var _downloadIcon:BitmapData;
      
      private static var DRAW_ORDER:Array = [];
      
      DRAW_ORDER.push("li");
      DRAW_ORDER.push("lh");
      DRAW_ORDER.push("ls");
      DRAW_ORDER.push("lc");
      DRAW_ORDER.push("bd");
      DRAW_ORDER.push("sh");
      DRAW_ORDER.push("lg");
      DRAW_ORDER.push("ch");
      DRAW_ORDER.push("ca");
      DRAW_ORDER.push("cc");
      DRAW_ORDER.push("cp");
      DRAW_ORDER.push("wa");
      DRAW_ORDER.push("rh");
      DRAW_ORDER.push("rs");
      DRAW_ORDER.push("rc");
      DRAW_ORDER.push("hd");
      DRAW_ORDER.push("fc");
      DRAW_ORDER.push("ey");
      DRAW_ORDER.push("hr");
      DRAW_ORDER.push("hrb");
      DRAW_ORDER.push("fa");
      DRAW_ORDER.push("ea");
      DRAW_ORDER.push("ha");
      DRAW_ORDER.push("he");
      DRAW_ORDER.push("ri");
      
      private var _SafeStr_6558:_SafeCls_6181;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _SafeStr_7512:_SafeCls_6039;
      
      private var _colors:Array;
      
      private var _useColors:Boolean;
      
      private var _SafeStr_8364:Boolean = false;
      
      private var _SafeStr_7264:BitmapData;
      
      private var _SafeStr_7106:Rectangle;
      
      private var _SafeStr_9169:int = 0;
      
      private var _SafeStr_7046:_SafeCls_4301;
      
      private var _SafeStr_2472:Boolean;
      
      private var _isDisabledForWearing:Boolean;
      
      private const THUMB_DIRECTIONS:Array = [2,6,0,4,3,1];
      
      public function AvatarEditorGridPartItem(param1:_SafeCls_5986, param2:_SafeCls_6181, param3:_SafeCls_6039, param4:Array, param5:Boolean = true, param6:Boolean = false)
      {
         super();
         _SafeStr_6558 = param2;
         _SafeStr_7512 = param3;
         _window = param1;
         _SafeStr_7308 = _window.findChildByTag("BG_COLOR");
         _colors = param4;
         _useColors = param5;
         _isDisabledForWearing = param6;
         if(param3 == null)
         {
            _SafeStr_7264 = new BitmapData(1,1,true,16777215);
         }
         if(param3 != null)
         {
            var _loc8_:Array = param3.parts;
            for each(var _loc7_ in null)
            {
               _SafeStr_9169 = Math.max(_SafeStr_9169,null.colorLayerIndex);
            }
         }
         _SafeStr_7046 = _SafeStr_6558.controller.manager.avatarRenderManager;
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMousetOut);
         updateThumbVisualization();
      }
      
      private function onMousetOut(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_8364)
         {
            _SafeStr_7308.visible = false;
         }
         _SafeStr_7308.blend = 1;
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_8364)
         {
            _SafeStr_7308.visible = true;
            _SafeStr_7308.blend = 0.5;
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_6558 = null;
         _SafeStr_7512 = null;
         if(_window != null)
         {
            if(!_window.disposed)
            {
               _window.dispose();
            }
         }
         _window = null;
         if(_SafeStr_7264)
         {
            _SafeStr_7264.dispose();
         }
         _SafeStr_7264 = null;
         _SafeStr_2472 = true;
         _downloadIcon = null;
         _SafeStr_7308 = null;
         _SafeStr_7106 = null;
         _SafeStr_7046 = null;
         _SafeStr_2472 = true;
         _colors = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_8364;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
         updateThumbVisualization();
      }
      
      public function get id() : int
      {
         if(_SafeStr_7512 == null)
         {
            return -1;
         }
         return _SafeStr_7512.id;
      }
      
      public function get colorLayerCount() : int
      {
         return _SafeStr_9169;
      }
      
      public function update() : void
      {
         updateThumbVisualization();
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_7264 = param1;
         updateThumbVisualization();
      }
      
      public function get partSet() : _SafeCls_6039
      {
         return _SafeStr_7512;
      }
      
      public function set colors(param1:Array) : void
      {
         _colors = param1;
         updateThumbVisualization();
      }
      
      private function updateThumbVisualization() : void
      {
         var _loc1_:BitmapData = null;
         var _loc3_:BitmapData = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc5_:_SafeCls_6139 = _window.findChildByName("bitmap") as _SafeCls_6139;
         if(_loc5_)
         {
            if(_SafeStr_7264 != null && !_useColors)
            {
               _loc1_ = _SafeStr_7264;
            }
            else
            {
               _loc1_ = renderThumb();
               if(!_loc1_)
               {
                  return;
               }
            }
            _loc3_ = _loc5_.bitmap ? _loc5_.bitmap : new BitmapData(_loc5_.width,_loc5_.height);
            _loc3_.fillRect(_loc3_.rect,16777215);
            _loc4_ = (_loc3_.width - _loc1_.width) / 2;
            _loc6_ = (_loc3_.height - _loc1_.height) / 2;
            _loc3_.copyPixels(_loc1_,_loc1_.rect,new Point(_loc4_,_loc6_),null,null,true);
            _loc5_.bitmap = _loc3_;
         }
         var _loc7_:_SafeCls_5959 = _window.findChildByTag("CLUB_ICON");
         var _loc2_:IStaticBitmapWrapperWindow = _window.findChildByTag("SELLABLE_ICON") as IStaticBitmapWrapperWindow;
         if(_SafeStr_7512)
         {
            _loc7_.visible = _SafeStr_7512.clubLevel > 0;
            _loc2_.visible = _SafeStr_7512.isSellable;
         }
         else
         {
            _loc7_.visible = false;
            _loc2_.visible = false;
         }
         if(_isDisabledForWearing)
         {
            setAlpha(_loc3_,0.2);
         }
         if(_SafeStr_7308 == null)
         {
            return;
         }
         _SafeStr_7308.visible = _SafeStr_8364;
         _SafeStr_7308.blend = 1;
         _window.invalidate();
      }
      
      private function analyzePartLayers() : Boolean
      {
         var _loc4_:* = null;
         var _loc6_:String = null;
         var _loc7_:BitmapDataAsset = null;
         var _loc3_:BitmapData = null;
         if(_SafeStr_6558 == null)
         {
            _SafeStr_7106 = null;
            return false;
         }
         if(!partSet || !partSet.parts || partSet.parts.length == 0)
         {
            _SafeStr_7106 = null;
            return false;
         }
         if(!_SafeStr_7046)
         {
            return false;
         }
         var _loc2_:_SafeCls_6023 = _SafeStr_7046.createFigureContainer(partSet.type + "-" + partSet.id);
         if(!_SafeStr_7046.isFigureReady(_loc2_))
         {
            _SafeStr_7046.downloadFigure(_loc2_,this);
            return false;
         }
         var _loc8_:int = 0;
         var _loc5_:Boolean = false;
         var _loc1_:Rectangle = new Rectangle();
         for each(_loc4_ in partSet.parts)
         {
            if(_loc5_)
            {
               _loc6_ = "h_std_" + _loc4_.type + "_" + _loc4_.id + "_" + THUMB_DIRECTIONS[_loc8_] + "_" + "0";
               _loc7_ = _SafeStr_7046.getAssetByName(_loc6_) as BitmapDataAsset;
            }
            else
            {
               _loc8_ = 0;
               while(!_loc5_ && _loc8_ < THUMB_DIRECTIONS.length)
               {
                  _loc6_ = "h_std_" + _loc4_.type + "_" + _loc4_.id + "_" + THUMB_DIRECTIONS[_loc8_] + "_" + "0";
                  _loc7_ = _SafeStr_7046.getAssetByName(_loc6_) as BitmapDataAsset;
                  if(_loc7_ && _loc7_.content)
                  {
                     _loc5_ = true;
                  }
                  else
                  {
                     _loc8_++;
                  }
               }
            }
            if(_loc7_ && _loc7_.content)
            {
               _loc3_ = _loc7_.content as BitmapData;
               _loc1_ = _loc1_.union(new Rectangle(-1 * _loc7_.offset.x,-1 * _loc7_.offset.y,_loc7_.rectangle.width,_loc7_.rectangle.height));
            }
         }
         if(_loc1_ && _loc1_.width > 0)
         {
            _SafeStr_7106 = _loc1_;
            return true;
         }
         return false;
      }
      
      private function renderThumb() : BitmapData
      {
         var _loc11_:IAsset = null;
         var _loc4_:BitmapData = null;
         var _loc3_:* = null;
         var _loc10_:String = null;
         var _loc12_:BitmapDataAsset = null;
         if(partSet == null)
         {
            return null;
         }
         if(_SafeStr_6558 == null)
         {
            return null;
         }
         if(_SafeStr_7106 == null)
         {
            if(!analyzePartLayers())
            {
               if(!_downloadIcon)
               {
                  _loc11_ = _SafeStr_6558.controller.manager.windowManager.assets.getAssetByName("avatar_editor_avatar_editor_download_icon");
                  _downloadIcon = _loc11_.content as BitmapData;
               }
               return _downloadIcon;
            }
         }
         if(!_SafeStr_7046)
         {
            return null;
         }
         _loc4_ = new BitmapData(_SafeStr_7106.width,_SafeStr_7106.height,true,16777215);
         var _loc5_:int = 0;
         var _loc9_:Boolean = false;
         var _loc14_:Array = partSet.parts.concat().sort(sortByDrawOrder);
         for each(_loc3_ in _loc14_)
         {
            _loc12_ = null;
            if(_loc9_)
            {
               _loc10_ = "h_std_" + _loc3_.type + "_" + _loc3_.id + "_" + THUMB_DIRECTIONS[_loc5_] + "_" + "0";
               _loc12_ = _SafeStr_7046.getAssetByName(_loc10_) as BitmapDataAsset;
            }
            else
            {
               _loc5_ = 0;
               while(!_loc9_ && _loc5_ < THUMB_DIRECTIONS.length)
               {
                  _loc10_ = "h_std_" + _loc3_.type + "_" + _loc3_.id + "_" + THUMB_DIRECTIONS[_loc5_] + "_" + "0";
                  _loc12_ = _SafeStr_7046.getAssetByName(_loc10_) as BitmapDataAsset;
                  if(_loc12_ && _loc12_.content)
                  {
                     _loc9_ = true;
                  }
                  else
                  {
                     _loc5_++;
                  }
               }
            }
            if(_loc12_)
            {
               var _loc1_:BitmapData = BitmapData(_loc12_.content);
               var _loc7_:int = -1 * _loc12_.offset.x - _SafeStr_7106.x;
               var _loc8_:int = -1 * _loc12_.offset.y - _SafeStr_7106.y;
               var _loc13_:ColorTransform = null;
               if(_useColors && _loc3_.colorLayerIndex > 0)
               {
                  var _loc2_:IPartColor = _colors[_loc3_.colorLayerIndex - 1];
               }
               _loc4_.copyPixels(null,_loc12_.rectangle,new Point(0,0),null,null,true);
            }
         }
         return _loc4_;
      }
      
      private function setAlpha(param1:BitmapData, param2:Number) : BitmapData
      {
         var _loc3_:Rectangle = new Rectangle(0,0,param1.width,param1.height);
         var _loc4_:ColorTransform = new ColorTransform();
         _loc4_.alphaMultiplier = param2;
         param1.colorTransform(_loc3_,_loc4_);
         return param1;
      }
      
      private function sortByDrawOrder(param1:_SafeCls_6246, param2:_SafeCls_6246) : Number
      {
         var _loc3_:Number = Number(DRAW_ORDER.indexOf(param1.type));
         var _loc4_:Number = Number(DRAW_ORDER.indexOf(param2.type));
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(param1.index < param2.index)
         {
            return -1;
         }
         if(param1.index > param2.index)
         {
            return 1;
         }
         return 0;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(!analyzePartLayers())
         {
            return;
         }
         updateThumbVisualization();
      }
      
      public function get isDisabledForWearing() : Boolean
      {
         return _isDisabledForWearing;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6023 = "_-c17"
 * @identifier _SafeCls_6039 = "_-BW"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6246 = "_-Z6"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7046 = "_-83"
 * @identifier _SafeStr_7106 = "_-E2P"
 * @identifier _SafeStr_7264 = "_-k17"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_7512 = "_-rN"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_9169 = "_-91V"
 */
