package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1443;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class _SafeCls_6162
   {
      
      public static const TYPE_REGULAR:int = 0;
      
      public static const TYPE_EXCLUSIVE:int = 1;
      
      public static const _SafeStr_3909:int = 2;
      
      public static const TYPE_LARGE:int = 3;
      
      public static const _SafeStr_3968:int = 4;
      
      public static const RIGHTS_MEMBERS:int = 0;
      
      public static const _SafeStr_10925:int = 1;
      
      private var _SafeStr_2158:GuildSettingsData;
      
      private var _SafeStr_8120:ISelectorWindow;
      
      private var _SafeStr_8866:IRadioButtonWindow;
      
      private var _SafeStr_9256:IRadioButtonWindow;
      
      private var _SafeStr_9369:IRadioButtonWindow;
      
      private var _SafeStr_8864:_SafeCls_6016;
      
      public function _SafeCls_6162()
      {
         super();
      }
      
      public function prepare(param1:_SafeCls_5986) : void
      {
         var _loc2_:_SafeCls_5986 = param1.findChildByName("step_cont_5") as _SafeCls_5986;
         _SafeStr_8120 = _loc2_.findChildByName("group_type_selector") as ISelectorWindow;
         _SafeStr_8866 = _loc2_.findChildByName("rb_type_regular") as IRadioButtonWindow;
         _SafeStr_8866.procedure = onRegularGuildType;
         _SafeStr_9256 = _loc2_.findChildByName("rb_type_exclusive") as IRadioButtonWindow;
         _SafeStr_9256.procedure = onExclusiveGuildType;
         _SafeStr_9369 = _loc2_.findChildByName("rb_type_private") as IRadioButtonWindow;
         _SafeStr_9369.procedure = onPrivateGuildType;
         _SafeStr_8864 = _loc2_.findChildByName("cb_member_rights") as _SafeCls_6016;
         _SafeStr_8864.procedure = onMembersHaveRights;
      }
      
      public function refresh(param1:_SafeCls_1443) : void
      {
         _SafeStr_2158 = new GuildSettingsData(param1);
         switch(_SafeStr_2158.guildType)
         {
            case 0:
               _SafeStr_8120.setSelected(_SafeStr_8866);
               break;
            case 1:
               _SafeStr_8120.setSelected(_SafeStr_9256);
               break;
            case 2:
               _SafeStr_8120.setSelected(_SafeStr_9369);
               break;
            default:
               _SafeStr_8120.setSelected(_SafeStr_8866);
         }
         if(_SafeStr_2158.rightsLevel == 0)
         {
            _SafeStr_8864.select();
         }
         else
         {
            _SafeStr_8864.unselect();
         }
         _SafeStr_8120.invalidate();
      }
      
      private function onRegularGuildType(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_2158.guildType = 0;
         }
      }
      
      private function onExclusiveGuildType(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_2158.guildType = 1;
         }
      }
      
      private function onPrivateGuildType(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_2158.guildType = 2;
         }
      }
      
      private function onMembersHaveRights(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_2158.rightsLevel = 0;
         }
         if(param1.type == "WE_UNSELECT")
         {
            _SafeStr_2158.rightsLevel = 1;
         }
      }
      
      public function resetModified() : void
      {
         if(_SafeStr_2158 != null && _SafeStr_2158.isModified)
         {
            _SafeStr_2158.resetModified();
         }
      }
      
      public function get guildType() : int
      {
         return _SafeStr_2158.guildType;
      }
      
      public function get rightsLevel() : int
      {
         return _SafeStr_2158.rightsLevel;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_2158 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1443 = "_-I2S"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6162 = "_-G24"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_3909 = "_-n1R"
 * @identifier _SafeStr_3968 = "_-LB"
 * @identifier _SafeStr_8120 = "_-O2a"
 * @identifier _SafeStr_8864 = "_-v1x"
 * @identifier _SafeStr_8866 = "_-zY"
 * @identifier _SafeStr_9256 = "_-E2H"
 * @identifier _SafeStr_9369 = "_-sc"
 * @identifier _SafeStr_10925 = "_-A1q"
 */
