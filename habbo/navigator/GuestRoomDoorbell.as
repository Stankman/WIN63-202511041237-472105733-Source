package com.sulake.habbo.navigator
{
   import _SafePkg_213._SafeCls_453;
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.geom.Point;
   
   public class GuestRoomDoorbell
   {
      
      private var _navigator:_SafeCls_4297;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8280:_SafeCls_1994;
      
      private var _SafeStr_9189:Boolean;
      
      public function GuestRoomDoorbell(param1:_SafeCls_4297)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:_SafeCls_1994, param2:Point = null, param3:Boolean = false) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_8280 = param1;
         _SafeStr_9189 = param3;
         createWindow();
         if(_window == null)
         {
            return;
         }
         if(param2 != null)
         {
            param2.offset(-_window.width / 2,-_window.height / 2);
            _window.setGlobalPosition(param2);
         }
         _window.visible = true;
         _window.activate();
         var _loc4_:ITextWindow = _window.findChildByName("room_name") as ITextWindow;
         if(_loc4_ != null)
         {
            _loc4_.text = param1.roomName;
         }
         if(_SafeStr_9189)
         {
            setText("info","${navigator.doorbell.waiting}");
            setText("cancel","${navigator.doorbell.button.cancel.entering}");
            showButton("ring",false);
         }
         else
         {
            setText("info","${navigator.doorbell.info}");
            setText("cancel","${generic.cancel}");
            showButton("ring",true);
         }
      }
      
      public function showWaiting() : void
      {
         show(_SafeStr_8280,null,true);
      }
      
      public function showNoAnswer() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.visible = true;
         _window.activate();
         setText("info","${navigator.doorbell.no.answer}");
         showButton("ring",false);
      }
      
      private function showButton(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5973 = _window.findChildByName(param1) as _SafeCls_5973;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.visible = param2;
      }
      
      private function createWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         var _loc2_:XmlAsset = _navigator.assets.getAssetByName("doorbell_xml") as XmlAsset;
         _window = _navigator.windowManager.buildFromXML(_loc2_.content as XML,2) as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         var _loc4_:_SafeCls_5973 = _window.findChildByName("ring") as _SafeCls_5973;
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",ringDoorbell);
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByName("cancel_region");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",close);
         }
         var _loc1_:_SafeCls_5959 = _window.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",close);
         }
      }
      
      private function setText(param1:String, param2:String) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.caption = param2;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
         }
         _window = null;
         _navigator = null;
         _SafeStr_8280 = null;
      }
      
      private function ringDoorbell(param1:WindowMouseEvent) : void
      {
         _navigator.goToRoom(_SafeStr_8280.flatId,true);
         hide();
      }
      
      private function close(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_SafeStr_9189 && _navigator != null)
         {
            _navigator.send(new _SafeCls_453());
         }
         _window.dispose();
         _window = null;
      }
      
      public function hide() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_453 = "_-Op"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_213 = "_-WL"
 * @identifier _SafeStr_8280 = "_-31L"
 * @identifier _SafeStr_9189 = "_-8w"
 */
