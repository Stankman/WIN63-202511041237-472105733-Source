package com.sulake.habbo.navigator
{
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class GuildInfoCtrl implements _SafeCls_47
   {
      
      private static const GUILD_INFO_NAME:String = "guild_info";
      
      private var _navigator:_SafeCls_4297;
      
      private var _groupId:int;
      
      public function GuildInfoCtrl(param1:_SafeCls_4297)
      {
         super();
         _navigator = param1;
      }
      
      public function dispose() : void
      {
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function refresh(param1:_SafeCls_5986, param2:_SafeCls_1994, param3:Boolean = false) : void
      {
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(param1.findChildByName("guild_info"));
         if(_loc5_ == null)
         {
            _loc5_ = _SafeCls_5986(_navigator.getXmlWindow("guild_info"));
            _loc5_.name = "guild_info";
            param1.addChild(_loc5_);
            _loc5_.addEventListener("WME_CLICK",onGuildInfo);
         }
         if(param2 == null || param2.habboGroupId < 1)
         {
            _loc5_.visible = false;
            return;
         }
         _loc5_.visible = true;
         _navigator.registerParameter("navigator.guildbase","groupName",param2.groupName);
         _loc5_.findChildByName("guild_base_txt").caption = _navigator.getText("navigator.guildbase");
         var _loc4_:_SafeCls_6241 = _SafeCls_6062(param1.findChildByName("guild_badge")).widget as _SafeCls_6241;
         _loc4_.badgeId = param2.groupBadgeCode;
         _loc4_.groupId = param2.habboGroupId;
         _groupId = param2.habboGroupId;
      }
      
      private function onGuildInfo(param1:_SafeCls_5966) : void
      {
         _navigator.send(new _SafeCls_286(_groupId,true));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_174 = "_-y1E"
 */
