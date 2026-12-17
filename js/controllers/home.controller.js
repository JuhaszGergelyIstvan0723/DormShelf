;(function (window, angular) {
  angular.module("myApp").controller("homeController", [
    '$scope',
    '$rootScope',
    'auth',
    function ($scope, $rootScope, auth) {
      $scope.auth=auth;
      console.log("Home controller run..")
    }
  ])
})(window, angular);