package com.sulake.habbo.friendbar.view
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class AbstractView extends _SafeCls_54
   {
      
      protected var _windowManager:_SafeCls_4295;
      
      protected var _avatarManager:_SafeCls_4301;
      
      protected var _localizationManager:_SafeCls_52;
      
      protected var _sessionDataManager:ISessionDataManager;
      
      protected var _tracking:_SafeCls_4304;
      
      public function AbstractView(param1:_SafeCls_65, param2:uint, param3:_SafeCls_55)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         })]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4304 = "_-SA"
 */
