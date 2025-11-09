package com.sulake.habbo.avatar.structure.animation
{
   public class AnimationFrame
   {
      
      private var _SafeStr_9050:int;
      
      private var _SafeStr_8215:String;
      
      public function AnimationFrame(param1:XML)
      {
         super();
         _SafeStr_9050 = parseInt(param1.@number);
         _SafeStr_8215 = param1.@assetpartdefinition;
      }
      
      public function get number() : int
      {
         return _SafeStr_9050;
      }
      
      public function get assetPartDefinition() : String
      {
         return _SafeStr_8215;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8215 = "_-u12"
 * @identifier _SafeStr_9050 = "_-G2N"
 */
