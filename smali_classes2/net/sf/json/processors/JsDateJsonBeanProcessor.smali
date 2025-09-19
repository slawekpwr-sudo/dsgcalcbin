.class public Lnet/sf/json/processors/JsDateJsonBeanProcessor;
.super Ljava/lang/Object;
.source "JsDateJsonBeanProcessor.java"

# interfaces
.implements Lnet/sf/json/processors/JsonBeanProcessor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public processBean(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 2

    .line 50
    instance-of p2, p1, Ljava/sql/Date;

    if-eqz p2, :cond_0

    .line 51
    new-instance p2, Ljava/util/Date;

    check-cast p1, Ljava/sql/Date;

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-direct {p2, v0, v1}, Ljava/util/Date;-><init>(J)V

    move-object p1, p2

    .line 53
    :cond_0
    nop

    instance-of p2, p1, Ljava/util/Date;

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    .line 54
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    .line 55
    check-cast p1, Ljava/util/Date;

    invoke-virtual {p2, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 56
    new-instance p1, Lnet/sf/json/JSONObject;

    invoke-direct {p1}, Lnet/sf/json/JSONObject;-><init>()V

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v1, "year"

    invoke-virtual {p1, v1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v1, "month"

    invoke-virtual {p1, v1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v1, "day"

    invoke-virtual {p1, v1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    const/16 v0, 0xb

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v1, "hours"

    invoke-virtual {p1, v1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    const/16 v0, 0xc

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v1, "minutes"

    invoke-virtual {p1, v1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    const/16 v0, 0xd

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v1, "seconds"

    invoke-virtual {p1, v1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    const/16 v0, 0xe

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result p2

    const-string v0, "milliseconds"

    invoke-virtual {p1, v0, p2}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;

    move-result-object p1

    goto :goto_0

    .line 64
    :cond_1
    new-instance p1, Lnet/sf/json/JSONObject;

    invoke-direct {p1, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    :goto_0
    return-object p1
.end method
