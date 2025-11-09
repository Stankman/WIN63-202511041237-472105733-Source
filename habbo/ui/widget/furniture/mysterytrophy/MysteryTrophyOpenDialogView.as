package com.sulake.habbo.ui.widget.furniture.mysterytrophy
{
   import _SafePkg_211._SafeCls_722;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class MysteryTrophyOpenDialogView implements _SafeCls_47
   {
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10362:String = "cancel";
      
      private static const _SafeStr_10260:String = "ok";
      
      private var _window:_SafeCls_5986;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6541:FurnitureContextMenuWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_8627:int;
      
      public function MysteryTrophyOpenDialogView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_6541.assets;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function open(param1:int) : void
      {
         _SafeStr_8627 = param1;
         setWindowContent();
         _window.visible = true;
      }
      
      private function setWindowContent() : void
      {
         var _loc1_:String = null;
         if(!_window)
         {
            _loc1_ = "mysterytrophy_xml";
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc1_).content as XML) as _SafeCls_5986;
            addClickListener("ok");
            addClickListener("cancel");
            addClickListener("header_button_close");
            _window.center();
         }
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         _window.findChildByName(param1).addEventListener("WME_CLICK",onMouseClick);
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel":
               close();
               break;
            case "ok":
               var _loc2_:String = getTrophyInscription();
               connection.send(new _SafeCls_722(_SafeStr_8627,null));
               close();
         }
      }
      
      private function getTrophyInscription() : String
      {
         var _loc1_:ITextFieldWindow = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("input") as ITextFieldWindow;
            if(_loc1_)
            {
               return _loc1_.text;
            }
         }
         return null;
      }
      
      private function get connection() : IConnection
      {
         return _SafeStr_6541.handler.container.connection;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_722 = "_-eP"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8627 = "_-Jq"
 * @identifier _SafeStr_10260 = "_-L2d"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10362 = "_-51C"
 */
