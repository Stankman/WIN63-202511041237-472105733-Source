package com.sulake.habbo.ui.widget.uihelpbubbles
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6225;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class UiHelpBubble
   {
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6541:UiHelpBubblesWidget;
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_2921:Point;
      
      private var _SafeStr_9460:String;
      
      private var _SafeStr_8833:Boolean;
      
      private var _bubble:_SafeCls_6225;
      
      private var _SafeStr_8420:_SafeCls_5973;
      
      private var _SafeStr_6750:_SafeCls_5986;
      
      private var _SafeStr_9703:Boolean;
      
      private var _SafeStr_8551:_SafeCls_6139;
      
      private var _SafeStr_9076:_SafeCls_5959;
      
      private var _SafeStr_9557:_SafeCls_5959;
      
      private var _SafeStr_7009:Function;
      
      public function UiHelpBubble(param1:UiHelpBubblesWidget, param2:HelpBubbleItem, param3:Boolean)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_2485 = param2.name;
         _SafeStr_9460 = param2.text;
         _SafeStr_8833 = param3;
         _SafeStr_9703 = param2.modal;
         createWindow();
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         if(_SafeStr_9076 != null && _SafeStr_7009 != null)
         {
            _SafeStr_9076.removeEventListener("WME_CLICK",_SafeStr_7009);
         }
         if(_SafeStr_6750)
         {
            _SafeStr_6750.dispose();
            _SafeStr_6750 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function addMouseClickListener(param1:_SafeCls_5959, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.setParamFlag(1,true);
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function createWindow() : void
      {
         var _loc4_:XmlAsset = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         if(_SafeStr_9703)
         {
            _loc4_ = _SafeStr_6541.assets.getAssetByName("ui_help_modal") as XmlAsset;
            _SafeStr_6750 = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML,3) as _SafeCls_5986;
         }
         if(_SafeStr_6750)
         {
            _SafeStr_6750.width = _SafeStr_6750.desktop.width;
            _SafeStr_6750.height = _SafeStr_6750.desktop.height;
            _SafeStr_8551 = _SafeStr_6750.findChildByName("bitmap") as _SafeCls_6139;
            addMouseClickListener(_SafeStr_8551,onActivateBubble);
         }
         var _loc2_:XmlAsset = _SafeStr_6541.assets.getAssetByName("ui_help_bubble") as XmlAsset;
         if(!_loc2_)
         {
            return;
         }
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML,3) as _SafeCls_5986;
         if(!_window)
         {
            return;
         }
         _SafeStr_8420 = _window.findChildByName("help_bubble_btn_ok") as _SafeCls_5973;
         _bubble = _window.findChildByName("bubble") as _SafeCls_6225;
         var _loc3_:ITextWindow = _window.findChildByName("help_bubble_text") as ITextWindow;
         if(_loc3_)
         {
            _loc3_.text = _SafeStr_9460;
            var _loc1_:int = _loc3_.textHeight;
            _window.height = 0 + 90;
            _SafeStr_8420.y = 0 + 30;
         }
         if(!_SafeStr_8833)
         {
            _SafeStr_8420.caption = _SafeStr_6541.localizations.getLocalization("alert.close.button","alert.close.button");
            addMouseClickListener(_SafeStr_8420,onLastBubble);
         }
         else
         {
            addMouseClickListener(_SafeStr_8420,onNext);
         }
         _window.visible = true;
      }
      
      public function show() : void
      {
         if(_window != null)
         {
            _window.visible = true;
            _window.activate();
         }
      }
      
      private function onActivateBubble(param1:WindowMouseEvent) : void
      {
         _SafeStr_6750.deactivate();
         _window.activate();
      }
      
      private function onNext(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_6541)
         {
            return;
         }
         if(_SafeStr_6750)
         {
            _SafeStr_6750.visible = false;
         }
         _SafeStr_6541.removeHelpBubble(_SafeStr_2485);
      }
      
      private function onLastBubble(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_6541)
         {
            return;
         }
         _SafeStr_6541.sendScriptProceedMessage();
         if(_SafeStr_6750)
         {
            _SafeStr_6750.visible = false;
         }
         _SafeStr_6541.removeHelpBubble(_SafeStr_2485);
      }
      
      public function setModal(param1:Rectangle) : void
      {
         if(!_SafeStr_8551)
         {
            return;
         }
         var _loc3_:BitmapData = new BitmapData(_SafeStr_6750.width,_SafeStr_6750.height,true,4292870144);
         var _loc2_:BitmapData = new BitmapData(param1.width,param1.height,true,16777215);
         _loc3_.copyPixels(_loc2_,_loc2_.rect,new Point(param1.x,param1.y));
         _SafeStr_8551.bitmap = _loc3_;
         _SafeStr_8551.invalidate();
      }
      
      public function setPosition(param1:Point) : void
      {
         _SafeStr_2921 = param1;
         _window.y = _SafeStr_2921.y;
         _window.x = _SafeStr_2921.x - _window.width / 2;
      }
      
      public function setArrowPos(param1:String, param2:int) : void
      {
         _bubble.direction = param1;
         _bubble.pointerOffset = param2 - 8;
      }
      
      public function setCallback(param1:_SafeCls_5959) : void
      {
         if(_SafeStr_7009 != null)
         {
            return;
         }
         _SafeStr_9076 = param1;
         if(!_SafeStr_8833)
         {
            _SafeStr_7009 = onLastBubble;
         }
         else
         {
            _SafeStr_7009 = onNext;
         }
         _SafeStr_9076.addEventListener("WME_CLICK",_SafeStr_7009);
      }
      
      public function setChatFieldCallback(param1:ITextFieldWindow) : void
      {
         if(_SafeStr_7009 != null)
         {
            return;
         }
         _SafeStr_9557 = param1;
         if(!_SafeStr_8833)
         {
            _SafeStr_7009 = onLastBubble;
         }
         else
         {
            _SafeStr_7009 = onNext;
         }
         _SafeStr_9557.addEventListener("WME_CLICK",_SafeStr_7009);
      }
      
      public function getWindow() : _SafeCls_5986
      {
         return _window;
      }
      
      public function getName() : String
      {
         return _SafeStr_2485;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6225 = "_-01E"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2921 = "_-n1C"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6750 = "_-ew"
 * @identifier _SafeStr_7009 = "_-o1L"
 * @identifier _SafeStr_8420 = "_-A1M"
 * @identifier _SafeStr_8551 = "_-p1W"
 * @identifier _SafeStr_8833 = "_-L2T"
 * @identifier _SafeStr_9076 = "_-U1s"
 * @identifier _SafeStr_9460 = "_-t1B"
 * @identifier _SafeStr_9557 = "_-i1m"
 * @identifier _SafeStr_9703 = "_-a1"
 */
