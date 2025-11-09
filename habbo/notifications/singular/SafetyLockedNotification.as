package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class SafetyLockedNotification
   {
      
      private static const TOOLBAR_EXTENSION_ID:String = "safety_locked_notification";
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private var _window:_SafeCls_6057;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_7787:ITextWindow;
      
      private var _SafeStr_2533:int;
      
      public function SafetyLockedNotification(param1:int, param2:_SafeCls_55, param3:_SafeCls_4295, param4:IHabboCatalog, param5:IHabboToolbar)
      {
         super();
         if(!param2 || !param3 || !param4)
         {
            return;
         }
         _catalog = param4;
         _toolbar = param5;
         _SafeStr_2533 = param1;
         var _loc6_:XmlAsset = param2.getAssetByName("safety_locked_notification_xml") as XmlAsset;
         if(_loc6_ == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc6_.content as XML) as _SafeCls_6057;
         if(_window == null)
         {
            return;
         }
         _window.procedure = eventHandler;
         _toolbar.extensionView.attachExtension("safety_locked_notification",_window);
         _SafeStr_7787 = _window.findChildByName("unlock_link") as ITextWindow;
         var _loc7_:IRegionWindow = _window.findChildByName("unlock_link_region") as IRegionWindow;
         if(_loc7_)
         {
            _loc7_.addEventListener("WME_OVER",onMouseOver);
            _loc7_.addEventListener("WME_OUT",onMouseOut);
         }
      }
      
      public function get visible() : Boolean
      {
         return _window && _window.visible;
      }
      
      public function dispose() : void
      {
         if(_toolbar)
         {
            _toolbar.extensionView.detachExtension("safety_locked_notification");
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _catalog = null;
      }
      
      private function eventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:String = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "unlock_link_region":
            case "unlock_link":
               _loc3_ = (_toolbar as _SafeCls_54).getProperty("link.format.safetylock_unlock");
               HabboWebTools.openWebPage(_loc3_,"habboMain");
               return;
            default:
               return;
         }
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_7787.textColor = 12247545;
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_7787.textColor = 16777215;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_7787 = "_-x1I"
 */
