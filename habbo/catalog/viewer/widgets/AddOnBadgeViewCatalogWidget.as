package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class AddOnBadgeViewCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      public function AddOnBadgeViewCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            events.removeEventListener("SELECT_PRODUCT",onSelectProduct);
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("addOnBadgeViewWidget");
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         return true;
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         var _loc2_:_SafeCls_6241 = null;
         if(!disposed && param1.offer.badgeCode)
         {
            _loc2_ = _SafeCls_6062(_window.findChildByName("badge")).widget as _SafeCls_6241;
            if(_loc2_ != null)
            {
               _loc2_.badgeId = param1.offer.badgeCode;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeCls_6241 = "_-aM"
 */
