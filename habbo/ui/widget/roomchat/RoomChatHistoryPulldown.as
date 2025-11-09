package com.sulake.habbo.ui.widget.roomchat
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomChatHistoryPulldown
   {
      
      public static const STATE_FADE_OUT:int = 3;
      
      public static const STATE_FADE_IN:int = 2;
      
      public static const STATE_VISIBLE:int = 1;
      
      public static const STATE_HIDDEN:int = 0;
      
      public static const PULLDOWN_WINDOW_HEIGHT:int = 39;
      
      private static const FADE_OUT_MS:int = 150;
      
      private static const FADE_IN_MS:int = 250;
      
      private var _SafeStr_6541:RoomChatWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6651:_SafeCls_6139;
      
      private var _SafeStr_6588:_SafeCls_5986;
      
      private var _SafeStr_6765:IRegionWindow;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _lastWidth:int = 0;
      
      private var _SafeStr_2288:int = -1;
      
      private var _SafeStr_9548:BitmapData;
      
      private var _SafeStr_9173:BitmapData;
      
      private var _SafeStr_10009:BitmapData;
      
      private var _SafeStr_9386:BitmapData;
      
      private var _SafeStr_9145:BitmapData;
      
      private var _SafeStr_9740:BitmapData;
      
      private var _SafeStr_9804:BitmapData;
      
      private var _regionRightMargin:int = 30;
      
      public function RoomChatHistoryPulldown(param1:RoomChatWidget, param2:_SafeCls_4295, param3:_SafeCls_5986, param4:_SafeCls_55)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param2;
         _SafeStr_7240 = param4;
         _SafeStr_6588 = param3;
         _SafeStr_9548 = (_SafeStr_7240.getAssetByName("chat_grapbar_bg") as BitmapDataAsset).content as BitmapData;
         _SafeStr_9173 = (_SafeStr_7240.getAssetByName("chat_grapbar_grip") as BitmapDataAsset).content as BitmapData;
         _SafeStr_10009 = (_SafeStr_7240.getAssetByName("chat_grapbar_handle") as BitmapDataAsset).content as BitmapData;
         _SafeStr_9386 = (_SafeStr_7240.getAssetByName("chat_grapbar_x") as BitmapDataAsset).content as BitmapData;
         _SafeStr_9145 = (_SafeStr_7240.getAssetByName("chat_grapbar_x_hi") as BitmapDataAsset).content as BitmapData;
         _SafeStr_9740 = (_SafeStr_7240.getAssetByName("chat_grapbar_x_pr") as BitmapDataAsset).content as BitmapData;
         _SafeStr_9804 = (_SafeStr_7240.getAssetByName("chat_history_bg") as BitmapDataAsset).content as BitmapData;
         _SafeStr_6651 = _windowManager.createWindow("chat_history_bg","",21,0,16,new Rectangle(0,0,param3.width,param3.height - 39),null,0,0) as _SafeCls_6139;
         _SafeStr_6588.addChild(_SafeStr_6651);
         _window = _windowManager.createWindow("chat_pulldown","",4,0,1 | 0x10,new Rectangle(0,_SafeStr_6588.height - 39,param3.width,39),null,0) as _SafeCls_5986;
         _SafeStr_6588.addChild(_window);
         _SafeStr_6765 = _windowManager.createWindow("REGIONchat_pulldown","",5,0,1 | 0x10 | 0 | 0,new Rectangle(0,0,param3.width,param3.height - 39),null,0) as IRegionWindow;
         if(_SafeStr_6765 != null)
         {
            _SafeStr_6765.background = true;
            _SafeStr_6765.mouseThreshold = 0;
            _SafeStr_6765.addEventListener("WME_DOWN",onPulldownMouseDown);
            _SafeStr_6588.addChild(_SafeStr_6765);
            _SafeStr_6765.toolTipCaption = "${chat.history.drag.tooltip}";
            _SafeStr_6765.toolTipDelay = 250;
         }
         var _loc6_:XmlAsset = param4.getAssetByName("chat_history_pulldown") as XmlAsset;
         _window.buildFromXML(_loc6_.content as XML);
         _window.addEventListener("WME_DOWN",onPulldownMouseDown);
         var _loc5_:_SafeCls_6139 = _window.findChildByName("GrapBarX") as _SafeCls_6139;
         if(_loc5_ != null)
         {
            _loc5_.mouseThreshold = 0;
            _loc5_.addEventListener("WME_CLICK",onCloseButtonClicked);
            _loc5_.addEventListener("WME_UP",onCloseButtonMouseUp);
            _loc5_.addEventListener("WME_DOWN",onCloseButtonMouseDown);
            _loc5_.addEventListener("WME_OVER",onCloseButtonMouseOver);
            _loc5_.addEventListener("WME_OUT",onCloseButtonMouseOut);
         }
         _window.background = true;
         _window.color = 0;
         _window.mouseThreshold = 0;
         this.state = 0;
         buildWindowGraphics();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6765 != null)
         {
            _SafeStr_6765.dispose();
            _SafeStr_6765 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6651 != null)
         {
            _SafeStr_6651.dispose();
            _SafeStr_6651 = null;
         }
      }
      
      public function update(param1:uint) : void
      {
         switch(state - 2)
         {
            case 0:
               _SafeStr_6651.blend += param1 / 250;
               _window.blend += param1 / 250;
               if(_window.blend >= 1)
               {
                  state = 1;
               }
               break;
            case 1:
               _SafeStr_6651.blend -= param1 / 150;
               _window.blend -= param1 / 150;
               if(_window.blend <= 0)
               {
                  state = 0;
               }
         }
      }
      
      public function set state(param1:int) : void
      {
         if(param1 == _SafeStr_2288)
         {
            return;
         }
         switch(param1)
         {
            case 0:
               if(_window == null || _SafeStr_6651 == null)
               {
                  return;
               }
               _window.visible = false;
               _SafeStr_6651.visible = false;
               _SafeStr_6765.visible = false;
               _SafeStr_2288 = param1;
               break;
            case 1:
               if(_SafeStr_2288 == 0)
               {
                  this.state = 2;
                  break;
               }
               if(_window == null || _SafeStr_6651 == null)
               {
                  return;
               }
               _window.visible = true;
               _SafeStr_6651.visible = true;
               _SafeStr_6765.visible = true;
               _SafeStr_2288 = param1;
               break;
            case 2:
               if(_window == null || _SafeStr_6651 == null)
               {
                  return;
               }
               _window.blend = 0;
               _SafeStr_6651.blend = 0;
               _window.visible = true;
               _SafeStr_6651.visible = true;
               _SafeStr_2288 = param1;
               break;
            case 3:
               if(_window == null || _SafeStr_6651 == null)
               {
                  return;
               }
               _window.blend = 1;
               _SafeStr_6651.blend = 1;
               _SafeStr_2288 = param1;
         }
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function containerResized(param1:Rectangle) : void
      {
         if(_window != null)
         {
            _window.x = 0;
            _window.y = _SafeStr_6588.height - 39;
            _window.width = _SafeStr_6588.width;
         }
         if(_SafeStr_6765 != null)
         {
            _SafeStr_6765.x = 0;
            _SafeStr_6765.y = _SafeStr_6588.height - 39;
            _SafeStr_6765.width = _SafeStr_6588.width - _regionRightMargin;
         }
         if(_SafeStr_6651 != null)
         {
            _SafeStr_6651.rectangle = _SafeStr_6588.rectangle;
            _SafeStr_6651.height -= 39;
         }
         buildWindowGraphics();
      }
      
      private function buildWindowGraphics() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_lastWidth == _window.width)
         {
            return;
         }
         _lastWidth = _window.width;
         var _loc6_:_SafeCls_6139 = _window.findChildByName("grapBarBg") as _SafeCls_6139;
         var _loc8_:_SafeCls_6139 = _window.findChildByName("GrapBarX") as _SafeCls_6139;
         var _loc1_:_SafeCls_6139 = _window.findChildByName("grapBarGripL") as _SafeCls_6139;
         var _loc9_:_SafeCls_6139 = _window.findChildByName("grapBarGripR") as _SafeCls_6139;
         var _loc4_:_SafeCls_6139 = _window.findChildByName("grapBarHandle") as _SafeCls_6139;
         var _loc11_:int = 5;
         if(_loc8_ != null && _loc4_ != null)
         {
            _loc4_.bitmap = _SafeStr_10009;
            _loc4_.disposesBitmap = false;
            _loc8_.bitmap = _SafeStr_9386;
            _loc8_.disposesBitmap = false;
            _regionRightMargin = _window.width - _loc8_.x;
         }
         _loc1_.width = _loc4_.x - _loc11_;
         _loc1_.x = 0;
         _loc9_.x = _loc4_.x + _loc4_.width + _loc11_;
         _loc9_.width = _loc8_.x - _loc11_ - _loc9_.x;
         if(_loc1_.width < 0)
         {
            _loc1_.width = 0;
         }
         if(_loc9_.width < 0)
         {
            _loc9_.width = 0;
         }
         var _loc10_:int = 0;
         if(_loc6_ != null && _loc1_ != null && _loc9_ != null)
         {
            try
            {
               _loc10_ = 1;
               var _loc2_:int = int(_loc6_.width);
               var _loc12_:int = int(_loc6_.height);
               _loc10_ = 2;
               _loc2_ = int(_loc1_.width);
               _loc12_ = int(_loc1_.height);
               _loc10_ = 3;
               _loc2_ = int(_loc9_.width);
               _loc12_ = int(_loc9_.height);
            }
            catch(e:Error)
            {
               throw new Error(e.message + " width:" + 0 + " height:" + 0 + " state:" + _loc10_,e.errorID);
            }
         }
         if(_SafeStr_6651 == null)
         {
            return;
         }
         _SafeStr_6651.bitmap = _SafeStr_9804;
         _SafeStr_6651.disposesBitmap = false;
      }
      
      private function tileBitmapHorz(param1:BitmapData, param2:BitmapData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = param2.width / param1.width;
         var _loc5_:Point = new Point();
         _loc4_ = 0;
         while(_loc4_ < _loc3_ + 1)
         {
            _loc5_.x = _loc4_ * param1.width;
            param2.copyPixels(param1,param1.rect,_loc5_);
            _loc4_++;
         }
      }
      
      private function onPulldownMouseDown(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.onPulldownMouseDown(param1);
         }
      }
      
      private function onCloseButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.onPulldownCloseButtonClicked(param1);
         }
      }
      
      private function onCloseButtonMouseOver(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         if(!_window.visible)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("GrapBarX") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.disposesBitmap = false;
            _loc2_.bitmap = _SafeStr_9145;
         }
      }
      
      private function onCloseButtonMouseOut(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         if(!_window.visible)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("GrapBarX") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.disposesBitmap = false;
            _loc2_.bitmap = _SafeStr_9386;
         }
      }
      
      private function onCloseButtonMouseDown(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         if(!_window.visible)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("GrapBarX") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.disposesBitmap = false;
            _loc2_.bitmap = _SafeStr_9740;
         }
      }
      
      private function onCloseButtonMouseUp(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         if(!_window.visible)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("GrapBarX") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.disposesBitmap = false;
            _loc2_.bitmap = _SafeStr_9145;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6588 = "_-u1v"
 * @identifier _SafeStr_6651 = "_-9"
 * @identifier _SafeStr_6765 = "_-y1l"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_9145 = "_-u2"
 * @identifier _SafeStr_9173 = "_-c18"
 * @identifier _SafeStr_9386 = "_-216"
 * @identifier _SafeStr_9548 = "_-L1d"
 * @identifier _SafeStr_9740 = "_-uD"
 * @identifier _SafeStr_9804 = "_-7X"
 * @identifier _SafeStr_10009 = "_-O15"
 */
