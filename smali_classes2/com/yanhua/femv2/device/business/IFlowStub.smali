.class public interface abstract Lcom/yanhua/femv2/device/business/IFlowStub;
.super Ljava/lang/Object;
.source "IFlowStub.java"


# virtual methods
.method public abstract changeFlow(I)V
.end method

.method public abstract changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
.end method

.method public abstract device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V
.end method

.method public abstract device_exception(Ljava/lang/String;)V
.end method

.method public abstract getFunctionUrl()Lcom/yanhua/femv2/device/business/FunctionUrl;
.end method

.method public abstract getType()I
.end method

.method public abstract notifyEndBusiness2Activity()V
.end method

.method public abstract sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V
.end method

.method public abstract sendDeviceDataToJavascript(ILjava/lang/String;)V
.end method

.method public abstract sendServerDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V
.end method
