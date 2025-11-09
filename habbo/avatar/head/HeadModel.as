package com.sulake.habbo.avatar.head
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   
   public class HeadModel extends CategoryBaseModel implements _SafeCls_6181
   {
      
      public function HeadModel(param1:HabboAvatarEditor)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         initCategory("hr");
         initCategory("ha");
         initCategory("he");
         initCategory("ea");
         initCategory("fa");
         _SafeStr_4000 = true;
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = new HeadView(this);
            if(_SafeStr_6543)
            {
               _SafeStr_6543.init();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
