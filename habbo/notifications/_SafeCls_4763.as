package com.sulake.habbo.notifications
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.utils._SafeCls_58;
   import flash.display.BitmapData;
   
   public interface _SafeCls_4763 extends IUnknown
   {
      
      function addItem(param1:String, param2:String, param3:String = null, param4:String = null, param5:Array = null) : void;
      
      function addItemWithBitmap(param1:String, param2:String, param3:BitmapData = null, param4:String = null, param5:Array = null) : void;
      
      function showNotification(param1:String, param2:_SafeCls_58 = null) : void;
      
      function addSongPlayingNotification(param1:String, param2:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4763 = "_-N21"
 */
