package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_1405._SafeCls_2040;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.utils._SafeCls_569;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   
   public class TalentProgressMeter implements _SafeCls_47
   {
      
      private const ACHIEVED_DIVIDER:String = "talent_achieved_div";
      
      private const UNACHIEVED_DIVIDER:String = "talent_unachieved_div";
      
      private const DIVIDER_WINDOW_PREFIX:String = "progress_divider_level_";
      
      private const AVATAR_GLOW_RADIUS:int = 10;
      
      private var _disposed:Boolean = false;
      
      private var _habboTalent:HabboTalent;
      
      private var _SafeStr_2452:TalentTrackController;
      
      private var _talentTrack:_SafeCls_2040;
      
      private var _SafeStr_6816:_SafeCls_5986;
      
      private var _divider:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6917:_SafeCls_6062;
      
      private var _SafeStr_8906:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_8934:IStaticBitmapWrapperWindow;
      
      public function TalentProgressMeter(param1:HabboTalent, param2:TalentTrackController)
      {
         super();
         _habboTalent = param1;
         _SafeStr_2452 = param2;
         _talentTrack = _SafeStr_2452.talentTrack;
         createMeter();
      }
      
      public function get width() : int
      {
         return _SafeStr_2452.window.width;
      }
      
      public function get progressPerLevelWidth() : int
      {
         return int(Math.floor(_SafeCls_569.lerp(_talentTrack.progressPerLevel,0,width)));
      }
      
      private function createMeter() : void
      {
         _SafeStr_6816 = _SafeCls_5986(_SafeStr_2452.window.findChildByName("progress_container"));
         _divider = IStaticBitmapWrapperWindow(_SafeStr_6816.removeChild(_SafeStr_6816.findChildByName("progress_level_divider")));
         _SafeStr_8906 = IStaticBitmapWrapperWindow(_SafeStr_6816.findChildByName("achieved_mid"));
         _SafeStr_8934 = IStaticBitmapWrapperWindow(_SafeStr_6816.findChildByName("unachieved_mid"));
         var _loc2_:int = 1;
         while(0 < _talentTrack.levels.length)
         {
            var _loc1_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_divider.clone());
            null.name = "progress_divider_level_" + 0;
            _SafeStr_6816.addChild(null);
            _loc2_++;
         }
         _SafeStr_6917 = _SafeCls_6062(_SafeStr_6816.findChildByName("progress_needle"));
         _SafeCls_6167(_SafeStr_6917.widget).figure = _habboTalent.sessionManager.figure;
         _SafeStr_6816.setChildIndex(_SafeStr_6917,_SafeStr_6816.numChildren - 1);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_divider)
            {
               _divider.dispose();
               _divider = null;
            }
            _SafeStr_8906 = null;
            _SafeStr_8934 = null;
            _SafeStr_6917 = null;
            _SafeStr_6816 = null;
            _talentTrack = null;
            _SafeStr_2452 = null;
            _habboTalent = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function resize() : void
      {
         var _loc5_:int = 0;
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc1_:int = Math.floor(_SafeCls_569.lerp(_talentTrack.totalProgress,0,width));
         _SafeStr_6816.width = width;
         _SafeStr_8934.width = width;
         _SafeStr_8906.width = _loc1_;
         _SafeStr_6917.x = _SafeCls_569.clamp(_loc1_ - int(_SafeStr_6917.width / 2),0,width - _SafeStr_6917.width);
         var _loc2_:_SafeCls_5959 = _SafeStr_6816.findChildByName("avatar_glow");
         _loc2_.x = _SafeStr_6917.x - 10;
         _loc2_.y = _SafeStr_6917.y - 10;
         _loc2_.width = _SafeStr_6917.width + 2 * 10;
         _loc2_.height = _SafeStr_6917.height + 2 * 10;
         var _loc3_:_SafeCls_5959 = _SafeStr_6816.findChildByName("progress_balloon");
         _loc3_.x = _SafeStr_6917.x + Math.floor(_SafeStr_6917.width / 2) - Math.floor(_loc3_.width / 2) + 5;
         _loc5_ = 1;
         while(_loc5_ < _talentTrack.levels.length)
         {
            _loc4_ = IStaticBitmapWrapperWindow(_SafeStr_6816.findChildByName("progress_divider_level_" + _loc5_));
            _loc4_.x = _loc5_ * progressPerLevelWidth;
            if(_loc4_.x < _loc1_)
            {
               _loc4_.assetUri = "talent_achieved_div";
            }
            else
            {
               _loc4_.assetUri = "talent_unachieved_div";
            }
            _loc4_.visible = true;
            _loc5_++;
         }
         _SafeStr_6816.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_569 = "_-H1k"
 * @identifier _SafeCls_2040 = "_-3L"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_1405 = "_-L12"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6816 = "_-7Q"
 * @identifier _SafeStr_6917 = "_-I1a"
 * @identifier _SafeStr_8906 = "_-Ol"
 * @identifier _SafeStr_8934 = "_-C1g"
 */
