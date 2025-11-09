package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class ClubPromoAlertView extends AlertView
   {
      
      private var _text:String;
      
      private var _SafeStr_9913:String;
      
      public function ClubPromoAlertView(param1:_SafeCls_4297, param2:String, param3:String, param4:String)
      {
         super(param1,"nav_promo_alert",param2);
         _text = param3;
         _SafeStr_9913 = param4;
      }
      
      override internal function setupAlertWindow(param1:_SafeCls_6138) : void
      {
         var _loc4_:_SafeCls_5986 = param1.content;
         _loc4_.findChildByName("body_text").caption = _text;
         _loc4_.findChildByName("promo_text").caption = _SafeStr_9913;
         var _loc3_:_SafeCls_5959 = _loc4_.findChildByName("ok");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onOk);
         }
         var _loc2_:_SafeCls_5959 = _loc4_.findChildByName("promo_container");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onPromo);
         }
      }
      
      private function onOk(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function onPromo(param1:WindowMouseEvent) : void
      {
         navigator.openCatalogClubPage("ClubPromoAlertView");
         dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_9913 = "_-vy"
 */
