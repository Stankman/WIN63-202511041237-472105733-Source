package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_6125;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class BitmapWrapperController extends BitmapDataController implements _SafeCls_6139, _SafeCls_6125
   {
      
      protected var _SafeStr_7077:Boolean;
      
      protected var _bitmapAssetName:String;
      
      public function BitmapWrapperController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         _SafeStr_7077 = Boolean(param5.getWindowFactory().getThemeManager().getPropertyDefaults(param3)._SafeStr_2484("handle_bitmap_disposing"));
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      public function get bitmap() : BitmapData
      {
         return _bitmapData;
      }
      
      public function set bitmap(param1:BitmapData) : void
      {
         if(_SafeStr_7077 && _bitmapData && param1 != _bitmapData)
         {
            _bitmapData.dispose();
         }
         _bitmapData = param1;
         fitSize();
         _context.invalidate(this,null,1);
      }
      
      public function set bitmapData(param1:BitmapData) : void
      {
         bitmap = param1;
      }
      
      public function get bitmapAssetName() : String
      {
         return _bitmapAssetName;
      }
      
      public function set bitmapAssetName(param1:String) : void
      {
         _bitmapAssetName = param1;
      }
      
      public function get disposesBitmap() : Boolean
      {
         return _SafeStr_7077;
      }
      
      public function set disposesBitmap(param1:Boolean) : void
      {
         _SafeStr_7077 = param1;
      }
      
      override public function clone() : _SafeCls_5959
      {
         var _loc1_:BitmapWrapperController = super.clone() as BitmapWrapperController;
         _loc1_._bitmapData = _SafeStr_7077 && _bitmapData ? _bitmapData.clone() : _bitmapData;
         _loc1_._SafeStr_7077 = _SafeStr_7077;
         _loc1_._bitmapAssetName = _bitmapAssetName;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         if(_bitmapData)
         {
            if(_SafeStr_7077)
            {
               _bitmapData.dispose();
            }
            _bitmapData = null;
         }
         super.dispose();
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.unshift(createProperty("handle_bitmap_disposing",_SafeStr_7077));
         _loc1_.unshift(createProperty("bitmap_asset_name",_bitmapAssetName));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "handle_bitmap_disposing":
                  _SafeStr_7077 = _loc2_.value as Boolean;
                  break;
               case "bitmap_asset_name":
                  _bitmapAssetName = _loc2_.value as String;
            }
         }
         super.properties = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_7077 = "_-j6"
 */
