package com.sulake.habbo.phonenumber
{
   import _SafePkg_2117.JSONDecoder;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6165;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   
   public class PhoneNumberCollectView
   {
      
      private static const INPUT_MAX_CHARS:int = 30;
      
      private static const ALL_COUNTRY_CODES:Array = ["VU","EC","VN","VI","DZ","VG","VE","DM","VC","DO","VA","DE","UZ","UY","DK","DJ","US","UG","UA","ET","ES","ER","EH","EG","EE","TZ","TT","TW","TV","GD","GE","GF","GA","GB","FR","FO","FK","FJ","FM","FI","WS","GY","GW","GU","GT","GR","GQ","WF","GP","GN","GM","GL","GI","GH","GG","RE","RO","AT","AS","AR","QA","AW","AU","AZ","BA","PT","AC","AD","PW","AG","AE","PR","PS","AF","AL","AI","AO","PY","AM","BW","TG","BY","TD","TK","BS","TJ","BR","BT","TH","TO","TN","TM","TL","CA","BZ","TR","BF","SV","BG","BH","SS","BI","ST","SY","BB","SZ","BD","BE","SX","BN","BO","BQ","BJ","TC","BL","TA","BM","CZ","SD","CY","SC","CX","CW","SE","SH","CV","SG","CU","SJ","SI","SL","SK","SN","SM","SO","SR","CI","RS","CG","CH","RU","RW","CF","CC","CD","CR","CO","CM","CN","SA","CK","SB","CL","LV","LU","LT","LY","LS","LR","MG","MH","ME","MF","MK","ML","MC","MD","MA","MV","MU","MX","MW","MZ","MY","MN","MM","MP","MO","MR","MQ","MT","MS","NF","NG","NI","NL","NA","NC","NE","NZ","NU"
      ,"NR","NP","NO","OM","PL","PM","PH","PK","PE","PF","PG","PA","HK","ZA","HN","HR","HT","HU","ZM","ZW","ID","IE","IL","IM","IN","IO","IQ","IR","YE","IS","IT","JE","YT","JP","JO","JM","KI","KH","KG","KE","KP","KR","KM","KN","KW","KY","KZ","LA","LC","LB","LI","LK"];
      
      private var _SafeStr_6578:HabboPhoneNumber;
      
      private var _window:_SafeCls_6138;
      
      private var _inputTextNeedsClearing:Boolean = true;
      
      private var _SafeStr_8217:Array;
      
      public function PhoneNumberCollectView(param1:HabboPhoneNumber, param2:Array)
      {
         super();
         _SafeStr_6578 = param1;
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_6578 = null;
      }
      
      public function handleSubmitFailure(param1:int) : void
      {
         _window.findChildByName("phone_number_input").caption = "";
         _inputTextNeedsClearing = true;
         setInputStates(true);
      }
      
      private function createWindow(param1:Array) : void
      {
         if(_window)
         {
            return;
         }
         _window = _SafeCls_6138(_SafeStr_6578.windowManager.buildFromXML(XML(_SafeStr_6578.assets.getAssetByName("phonenumber_collect_xml").content)));
         _window.center();
         _window.findChildByName("never_link").procedure = onInput;
         _window.findChildByName("skip_link").procedure = onInput;
         _window.findChildByName("ok_button").procedure = onInput;
         _window.findChildByName("header_button_close").procedure = onInput;
         _window.findChildByName("phone_number_input").procedure = onInput;
         ITextFieldWindow(_window.findChildByName("phone_number_input")).maxChars = 30;
         var _loc6_:String = _SafeStr_6578.localizationManager.getLocalization("phone.number.collect.countries") || "{}";
         var _loc3_:Object = new JSONDecoder(_loc6_,false).getValue();
         var _loc8_:Array = ALL_COUNTRY_CODES.concat();
         _SafeStr_8217 = [];
         for each(var _loc5_ in _loc8_)
         {
            var _loc9_:String = _loc3_[null];
            if(_loc9_ != null && null.length > 0)
            {
               _SafeStr_8217.push({
                  "code":null,
                  "name":null
               });
            }
         }
         _SafeStr_8217.sortOn("name");
         var _loc7_:int = param1.length - 1;
         while(true)
         {
            _loc5_ = param1[0];
            if(ALL_COUNTRY_CODES.indexOf(null) != -1)
            {
               var _loc4_:String = _loc3_[null];
               _SafeStr_8217.unshift({
                  "code":null,
                  "name":null
               });
            }
            _loc7_--;
         }
      }
      
      private function createCountrySelectorMenuItem(param1:String, param2:String) : _SafeCls_5959
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_6578.windowManager.buildFromXML(XML(_SafeStr_6578.assets.getAssetByName("phonenumber_country_menu_item_xml").content)));
         _loc3_.name = param1;
         _loc3_.findChildByName("country_code").caption = param2;
         return _loc3_;
      }
      
      private function get selectedCountryCode() : String
      {
         var _loc2_:_SafeCls_6165 = _SafeCls_6165(_window.findChildByName("country_list"));
         if(_loc2_.selection == -1)
         {
            return "NOT_SELECTED";
         }
         var _loc1_:Object = _SafeStr_8217[_loc2_.selection];
         return _loc1_ != null ? _loc1_.code : "--";
      }
      
      private function onNeverAgainConfirmClose(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK" && _SafeStr_6578)
         {
            _SafeStr_6578.setNeverAgain();
         }
         param1.dispose();
      }
      
      private function setInputStates(param1:Boolean) : void
      {
         _window.findChildByName("ok_button").disable();
         if(param1)
         {
            _window.findChildByName("phone_number_input").enable();
            _window.findChildByName("never_link").visible = true;
            _window.findChildByName("skip_link").visible = true;
            _window.findChildByName("header_button_close").enable();
            _window.findChildByName("country_list").enable();
         }
         else
         {
            _window.findChildByName("phone_number_input").disable();
            _window.findChildByName("never_link").visible = false;
            _window.findChildByName("skip_link").visible = false;
            _window.findChildByName("header_button_close").disable();
            _window.findChildByName("country_list").disable();
         }
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "header_button_close":
               case "skip_link":
                  _SafeStr_6578.setCollectViewMinimized(true);
                  break;
               case "never_link":
                  _SafeStr_6578.windowManager.confirm("${phone.number.never.again.confirm.title}","${phone.number.never.again.confirm.text}",0,onNeverAgainConfirmClose);
                  break;
               case "ok_button":
                  _SafeStr_6578.sendTryPhoneNumber(selectedCountryCode,_window.findChildByName("phone_number_input").caption);
                  setInputStates(false);
                  break;
               case "phone_number_input":
                  if(_inputTextNeedsClearing)
                  {
                     _window.findChildByName("phone_number_input").caption = "";
                     _inputTextNeedsClearing = false;
                  }
                  ITextFieldWindow(_window.findChildByName("phone_number_input")).textColor = 0;
            }
         }
         if(param1.type == "WKE_KEY_UP" && param1.target.name == "phone_number_input")
         {
            if(_window.findChildByName("phone_number_input").caption != null && _window.findChildByName("phone_number_input").caption.length > 0)
            {
               _window.findChildByName("ok_button").enable();
            }
            else
            {
               _window.findChildByName("ok_button").disable();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6165 = "_-X4"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_8217 = "_-t2"
 */
