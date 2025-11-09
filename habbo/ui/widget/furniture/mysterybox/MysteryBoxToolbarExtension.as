package com.sulake.habbo.ui.widget.furniture.mysterybox
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.MysteryBoxKeysUpdateEvent;
   import com.sulake.habbo.ui.handler.FurnitureContextMenuWidgetHandler;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.utils.Dictionary;
   
   public class MysteryBoxToolbarExtension implements _SafeCls_47
   {
      
      private static const _SafeStr_10692:String = "mystery_box_toolbar_extension_minimised";
      
      public static const KEY_COLORS:Dictionary = new Dictionary();
      
      KEY_COLORS["purple"] = 9452386;
      KEY_COLORS["blue"] = 3891856;
      KEY_COLORS["green"] = 6459451;
      KEY_COLORS["yellow"] = 10658089;
      KEY_COLORS["lilac"] = 6897548;
      KEY_COLORS["orange"] = 10841125;
      KEY_COLORS["turquoise"] = 2661026;
      KEY_COLORS["red"] = 10104881;
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6562:FurnitureContextMenuWidgetHandler;
      
      public function MysteryBoxToolbarExtension(param1:FurnitureContextMenuWidgetHandler)
      {
         super();
         _SafeStr_6562 = param1;
      }
      
      public function createWindow() : void
      {
         var _loc1_:XML = _SafeStr_6562.widget.assets.getAssetByName("mystery_box_toolbar_extension").content as XML;
         _window = _SafeStr_6562.container.windowManager.buildFromXML(_loc1_) as _SafeCls_5986;
         _window.findChildByName("faq_link").visible = _SafeStr_6562.container.config.getProperty("mysterybox.faq.url") != "";
         _window.procedure = windowProcedure;
         _SafeStr_6562.container.toolbar.extensionView.attachExtension("mystery_box",_window);
         var _loc2_:ISessionDataManager = _SafeStr_6562.container.sessionDataManager;
         _loc2_.events.addEventListener("mbke_update",onKeysUpdated);
         setMinimised(minimised);
         setKeyColors(_loc2_.mysteryBoxColor,_loc2_.mysteryKeyColor);
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "minimize_region":
               setMinimised(true);
               break;
            case "maximize_region":
               setMinimised(false);
               break;
            case "faq_link":
               HabboWebTools.openWebPage(_SafeStr_6562.container.config.getProperty("mysterybox.faq.url"),"habboMain");
         }
      }
      
      private function setKeyColors(param1:String, param2:String) : void
      {
         var _loc3_:* = 0;
         var _loc6_:* = 0;
         if(_window == null)
         {
            return;
         }
         var _loc5_:Boolean = param1 != null && param1 != "";
         _window.findChildByName("box_colour").visible = _loc5_;
         _window.findChildByName("box_overlay").visible = _loc5_;
         _window.findChildByName("small_box").visible = _loc5_ && minimised;
         IRegionWindow(_window.findChildByName("box_region")).toolTipCaption = _loc5_ ? "${mysterybox.tracker.box." + param1.toLowerCase() + "}" : "";
         if(_loc5_)
         {
            _loc3_ = uint(KEY_COLORS[param1.toLowerCase()]);
            _window.findChildByName("box_colour").color = _loc3_;
            _window.findChildByName("small_box").color = _loc3_;
         }
         var _loc4_:Boolean = param2 != null && param2 != "";
         _window.findChildByName("key_colour").visible = _loc4_;
         _window.findChildByName("key_overlay").visible = _loc4_;
         _window.findChildByName("small_key").visible = _loc4_ && minimised;
         IRegionWindow(_window.findChildByName("key_region")).toolTipCaption = _loc4_ ? "${mysterybox.tracker.key." + param2.toLowerCase() + "}" : "";
         if(_loc4_)
         {
            _loc6_ = uint(KEY_COLORS[param2.toLowerCase()]);
            _window.findChildByName("key_colour").color = _loc6_;
            _window.findChildByName("small_key").color = _loc6_;
         }
      }
      
      private function onKeysUpdated(param1:MysteryBoxKeysUpdateEvent) : void
      {
         setKeyColors(param1.boxColor,param1.keyColor);
      }
      
      private function get minimised() : Boolean
      {
         return _SafeStr_6562 != null && Boolean(_SafeStr_6562.container.config.getBoolean("mystery_box_toolbar_extension_minimised"));
      }
      
      private function setMinimised(param1:Boolean) : void
      {
         if(_SafeStr_6562 != null && _window != null)
         {
            if(param1)
            {
               _window.findChildByName("minimize_region").visible = false;
               _window.findChildByName("maximize_region").visible = true;
               _window.findChildByName("small_box").visible = _window.findChildByName("box_colour").visible;
               _window.findChildByName("small_key").visible = _window.findChildByName("key_colour").visible;
               _window.height = 25;
            }
            else
            {
               _window.findChildByName("minimize_region").visible = true;
               _window.findChildByName("maximize_region").visible = false;
               _window.findChildByName("small_box").visible = false;
               _window.findChildByName("small_key").visible = false;
               _window.height = 137;
            }
            _SafeStr_6562.container.config.setProperty("mystery_box_toolbar_extension_minimised",param1.toString());
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6562 != null)
         {
            _SafeStr_6562.container.toolbar.extensionView.detachExtension("mystery_box");
            _SafeStr_6562.container.sessionDataManager.events.removeEventListener("mbke_update",onKeysUpdated);
            _SafeStr_6562 = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_10692 = "_-o12"
 */
