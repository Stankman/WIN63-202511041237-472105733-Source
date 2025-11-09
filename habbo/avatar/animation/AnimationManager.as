package com.sulake.habbo.avatar.animation
{
   import com.sulake.habbo.avatar.AvatarStructure;
   import flash.utils.Dictionary;
   
   public class AnimationManager implements _SafeCls_5989
   {
      
      private var _SafeStr_7018:Dictionary;
      
      public function AnimationManager()
      {
         super();
         _SafeStr_7018 = new Dictionary();
      }
      
      public function registerAnimation(param1:AvatarStructure, param2:XML) : Boolean
      {
         var _loc3_:String = String(param2.@name);
         _SafeStr_7018[_loc3_] = new Animation(param1,param2);
         return true;
      }
      
      public function getAnimation(param1:String) : _SafeCls_6183
      {
         return _SafeStr_7018[param1];
      }
      
      public function getLayerData(param1:String, param2:int, param3:String) : _SafeCls_6150
      {
         var _loc4_:Animation = _SafeStr_7018[param1] as Animation;
         if(_loc4_ != null)
         {
            return _loc4_.getLayerData(param2,param3);
         }
         return null;
      }
      
      public function get animations() : Dictionary
      {
         return _SafeStr_7018;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5989 = "_-B1U"
 * @identifier _SafeCls_6150 = "_-Cs"
 * @identifier _SafeCls_6183 = "_-X"
 * @identifier _SafeStr_7018 = "_-71C"
 */
