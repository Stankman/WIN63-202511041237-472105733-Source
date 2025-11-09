package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_166._SafeCls_985;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   
   public class BuyGuildWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _button:_SafeCls_5973;
      
      public function BuyGuildWidget(param1:_SafeCls_5986)
      {
         super(param1);
         if(_button)
         {
            _button.removeEventListener("WME_CLICK",onButtonClicked);
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _button = window.findChildByName("start_guild_purchase") as _SafeCls_5973;
         _button.addEventListener("WME_CLICK",onButtonClicked);
         return true;
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(HabboTracking.getInstance() != null)
         {
            HabboTracking.getInstance().trackGoogle("groupPurchase","catalogBuyClicked");
         }
         page.viewer.catalog.connection.send(new _SafeCls_985());
         page.viewer.catalog.toggleCatalog("NORMAL");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_985 = "_-hP"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafePkg_166 = "_-71J"
 */
