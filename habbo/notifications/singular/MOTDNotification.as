package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class MOTDNotification
   {
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2157:_SafeCls_52;
      
      private var _SafeStr_2387:Array;
      
      private const LIST_ITEM_HEIGHT_MARGIN:int = 20;
      
      public function MOTDNotification(param1:Array, param2:_SafeCls_55, param3:_SafeCls_4295)
      {
         super();
         if(!param3 || !param2)
         {
            return;
         }
         _SafeStr_2387 = param1;
         var _loc6_:XmlAsset = param2.getAssetByName("motd_notification_xml") as XmlAsset;
         if(_loc6_ == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc6_.content as XML) as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         _window.procedure = eventHandler;
         _window.center();
         var _loc5_:XmlAsset = param2.getAssetByName("motd_notification_item_xml") as XmlAsset;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_5986 = param3.buildFromXML(_loc5_.content as XML) as _SafeCls_5986;
         var _loc10_:IItemListWindow = _window.findChildByName("message_list") as IItemListWindow;
         for each(var _loc9_ in _SafeStr_2387)
         {
            var _loc8_:_SafeCls_5986 = _loc4_.clone() as _SafeCls_5986;
            var _loc7_:ITextWindow = _loc8_.findChildByName("message_text") as ITextWindow;
            _loc7_.text = null;
            null.height = null.textHeight + 20;
            _loc10_.addListItem(null);
         }
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_2157 = null;
      }
      
      private function eventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "close":
            case "header_button_close":
               dispose();
               return;
            default:
               return;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2387 = "_-42D"
 */
