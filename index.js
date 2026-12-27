  const express= require('express');
  var cors = require('cors');
  const connection= require('./connection');
  const userRoutes=require('./routes/user');
  const productRoute= require('./routes/product');
  const categoryRoute = require('./routes/category');
  const billRoute = require('./routes/bill');
  const dashboardRoute = require('./routes/dashboard');
  const app=express();
  app.use(cors());
  //to parse incoming requests with URL-encoded payloads—typically data sent from traditional HTML <form> submissions using POST or PUT 
  // methods—so you can access it easily via req.body
  app.use(express.urlencoded({extended:true}));// it allows to parse nested objects in the request body, 
                                              //which can be useful when dealing with complex data structures.
  app.use(express.json());
  app.use('/user', userRoutes);
  app.use('/category', categoryRoute);
  app.use('/product', productRoute);
  app.use('/bill', billRoute);
  app.use('/dashboard',dashboardRoute);

  module.exports=app;