package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoListItem;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   
   public class ExtraInfoBundlesInfoItem extends ExtraInfoListItem
   {
      
      private var _catalog:HabboCatalog;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6541:BundlePurchaseExtraInfoWidget;
      
      public function ExtraInfoBundlesInfoItem(param1:BundlePurchaseExtraInfoWidget, param2:int, param3:ExtraInfoItemData, param4:HabboCatalog)
      {
         super(param1,param2,param3,2,true);
         _catalog = param4;
         _SafeStr_6541 = param1;
      }
      
      override public function getRenderedWindow() : _SafeCls_5986
      {
         if(_window == null)
         {
            createWindow();
         }
         return _window;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_5986(_catalog.utils.createWindow("bundlesInfoItem"));
         _window.procedure = windowProcedure;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6541.events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_ITEM_CLICKED",data,id));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
