package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class ProductDisplayWrapper implements IProductDisplayInfo
   {
      
      private var _SafeStr_9363:_SafeCls_6006;
      
      public function ProductDisplayWrapper(param1:_SafeCls_6006)
      {
         super();
         _SafeStr_9363 = param1;
      }
      
      public static function isSupported(param1:String) : Boolean
      {
         return param1 == "chat_style";
      }
      
      public function get productTypeId() : int
      {
         var _loc1_:* = _SafeStr_9363.productType;
         if("chat_style" !== _loc1_)
         {
            return 0;
         }
         return 9;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_9363.extraParam;
      }
      
      public function get petFigureString() : String
      {
         return "";
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return undefined;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeStr_9363 = "_-D23"
 */
