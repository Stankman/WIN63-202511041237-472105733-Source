package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import flash.display.BitmapData;
   
   public interface _SafeCls_6006 extends _SafeCls_5993, _SafeCls_47
   {
      
      function get productType() : String;
      
      function get productClassId() : int;
      
      function set extraParam(param1:String) : void;
      
      function get extraParam() : String;
      
      function get productCount() : int;
      
      function get productData() : _SafeCls_6043;
      
      function get furnitureData() : _SafeCls_5982;
      
      function get isUniqueLimitedItem() : Boolean;
      
      function get isColorable() : Boolean;
      
      function get uniqueLimitedItemSeriesSize() : int;
      
      function get uniqueLimitedItemsLeft() : int;
      
      function set uniqueLimitedItemsLeft(param1:int) : void;
      
      function initIcon(param1:_SafeCls_6180, param2:_SafeCls_5993 = null, param3:_SafeCls_4502 = null, param4:_SafeCls_5979 = null, param5:_SafeCls_6139 = null, param6:IStuffData = null, param7:Function = null) : BitmapData;
      
      function set view(param1:_SafeCls_5986) : void;
      
      function set grid(param1:IItemGrid) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6180 = "_-Q1w"
 */
