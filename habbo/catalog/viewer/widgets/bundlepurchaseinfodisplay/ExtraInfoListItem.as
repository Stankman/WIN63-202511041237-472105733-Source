package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   
   public class ExtraInfoListItem implements _SafeCls_47
   {
      
      public static const ALIGN_TOP:int = 0;
      
      public static const ALIGN_BOTTOM:int = 1;
      
      public static const ALIGN_OVERLAY:int = 2;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2158:ExtraInfoItemData;
      
      private var _SafeStr_9066:int;
      
      private var _SafeStr_9759:Boolean;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9993:Number;
      
      private var _SafeStr_9841:Number;
      
      private var _SafeStr_9493:Boolean = false;
      
      public function ExtraInfoListItem(param1:BundlePurchaseExtraInfoWidget, param2:int, param3:ExtraInfoItemData, param4:int = 0, param5:Boolean = false)
      {
         super();
         _SafeStr_2485 = param2;
         _SafeStr_2158 = param3;
         _SafeStr_9066 = param4;
         _SafeStr_9759 = param5;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         _SafeStr_2158 = null;
         _disposed = true;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function get data() : ExtraInfoItemData
      {
         return _SafeStr_2158;
      }
      
      public function set data(param1:ExtraInfoItemData) : void
      {
         _SafeStr_2158 = param1;
      }
      
      public function get alignment() : int
      {
         return _SafeStr_9066;
      }
      
      public function get alwaysOnTop() : Boolean
      {
         return _SafeStr_9759;
      }
      
      public function get creationSeconds() : Number
      {
         return _SafeStr_9993;
      }
      
      public function set creationSeconds(param1:Number) : void
      {
         _SafeStr_9993 = param1;
      }
      
      public function get isItemRemoved() : Boolean
      {
         return _SafeStr_9493;
      }
      
      public function get removalSeconds() : Number
      {
         return _SafeStr_9841;
      }
      
      public function set removalSeconds(param1:Number) : void
      {
         _SafeStr_9841 = param1;
         _SafeStr_9493 = true;
      }
      
      public function getRenderedWindow() : _SafeCls_5986
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_9066 = "_-jj"
 * @identifier _SafeStr_9493 = "_-xh"
 * @identifier _SafeStr_9759 = "_-Aq"
 * @identifier _SafeStr_9841 = "_-Lk"
 * @identifier _SafeStr_9993 = "_-C12"
 */
