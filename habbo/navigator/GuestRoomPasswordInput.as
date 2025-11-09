package com.sulake.habbo.navigator
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6044;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.geom.Point;
   
   public class GuestRoomPasswordInput
   {
      
      private var _navigator:_SafeCls_4297;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8280:_SafeCls_1994;
      
      public function GuestRoomPasswordInput(param1:_SafeCls_4297)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:_SafeCls_1994, param2:Point = null) : void
      {
         _SafeStr_8280 = param1;
         if(_SafeStr_8280 == null)
         {
            return;
         }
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
         var _loc3_:ITextWindow = _window.findChildByName("room_name") as ITextWindow;
         if(_loc3_ != null && param1 != null)
         {
            _loc3_.text = param1.roomName;
         }
         var _loc4_:_SafeCls_6044 = _window.findChildByName("password_input") as _SafeCls_6044;
         if(_loc4_ != null)
         {
            _loc4_.text = "";
         }
         setInfoText("${navigator.password.info}");
      }
      
      private function createWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         var _loc2_:XmlAsset = _navigator.assets.getAssetByName("password_input_xml") as XmlAsset;
         _window = _navigator.windowManager.buildFromXML(_loc2_.content as XML,2) as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         var _loc4_:_SafeCls_5973 = _window.findChildByName("try") as _SafeCls_5973;
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onTry);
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
      
      public function showRetry() : void
      {
         show(_SafeStr_8280);
         setInfoText("${navigator.password.retryinfo}");
      }
      
      private function setInfoText(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:ITextWindow = _window.findChildByName("info") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.caption = param1;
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
      
      private function onTry(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_6044 = _window.findChildByName("password_input") as _SafeCls_6044;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:String = _loc3_.text;
         _navigator.goToRoom(_SafeStr_8280.flatId,true,_loc2_);
         hide();
      }
      
      private function close(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         _window.dispose();
         _window = null;
      }
      
      private function hide(param1:WindowMouseEvent = null) : void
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
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_6044 = "_-c1b"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_8280 = "_-31L"
 */
