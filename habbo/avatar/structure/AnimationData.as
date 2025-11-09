package com.sulake.habbo.avatar.structure
{
   import com.sulake.habbo.avatar.actions._SafeCls_6207;
   import com.sulake.habbo.avatar.structure.animation.*;
   import flash.utils.Dictionary;
   
   public class AnimationData implements IStructureData
   {
      
      private var _SafeStr_2713:Dictionary;
      
      public function AnimationData()
      {
         super();
         _SafeStr_2713 = new Dictionary();
      }
      
      public function parse(param1:XML) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         for each(var _loc2_ in param1.action)
         {
            _SafeStr_2713[String(_loc2_.@id)] = new AnimationAction(_loc2_);
         }
         return true;
      }
      
      public function appendXML(param1:XML) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         for each(var _loc2_ in param1.action)
         {
            _SafeStr_2713[String(_loc2_.@id)] = new AnimationAction(_loc2_);
         }
         return true;
      }
      
      public function getAction(param1:_SafeCls_6207) : AnimationAction
      {
         return _SafeStr_2713[param1.id];
      }
      
      public function getFrameCount(param1:_SafeCls_6207) : int
      {
         var _loc2_:AnimationAction = getAction(param1);
         if(!_loc2_)
         {
            return 0;
         }
         return _loc2_.frameCount;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeStr_2713 = "_-G2Z"
 */
