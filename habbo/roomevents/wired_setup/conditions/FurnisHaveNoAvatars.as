package com.sulake.habbo.roomevents.wired_setup.conditions
{
   public class FurnisHaveNoAvatars extends FurnisHaveAvatars
   {
      
      public function FurnisHaveNoAvatars()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.NOT_FURNIS_HAVE_AVATARS;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6492 = "_-32x"
 */
