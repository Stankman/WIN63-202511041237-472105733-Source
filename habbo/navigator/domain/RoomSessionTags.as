package com.sulake.habbo.navigator.domain
{
   import _SafePkg_156._SafeCls_1063;
   
   public class RoomSessionTags
   {
      
      private var _tag1:String;
      
      private var _tag2:String;
      
      public function RoomSessionTags(param1:String, param2:String)
      {
         super();
         _tag1 = param1;
         _tag2 = param2;
      }
      
      public function getMsg() : _SafeCls_1063
      {
         return new _SafeCls_1063(_tag1,_tag2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1063 = "_-N7"
 * @identifier _SafePkg_156 = "_-y1G"
 */
