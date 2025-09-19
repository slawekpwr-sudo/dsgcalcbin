.class public Lcom/yanhua/femv2/xml/mode/Menual;
.super Ljava/lang/Object;
.source "Menual.java"


# static fields
.field public static final ADDRESS:Ljava/lang/String; = "address"

.field public static final CLASS:Ljava/lang/String; = "class"

.field public static final DEV:Ljava/lang/String; = "dev"

.field public static final DIR:Ljava/lang/String; = "dir"

.field public static final ECU:Ljava/lang/String; = "ecu"

.field public static final ENTRY:Ljava/lang/String; = "entry"

.field public static final FUNCTION_ID:Ljava/lang/String; = "functionId"

.field public static final HDP:Ljava/lang/String; = "hdp"

.field public static final HELP:Ljava/lang/String; = "help"

.field public static final IMG:Ljava/lang/String; = "img"

.field public static final ITEM:Ljava/lang/String; = "item"

.field public static final LIC:Ljava/lang/String; = "lic"

.field public static final MENU:Ljava/lang/String; = "menu"

.field public static final NAME:Ljava/lang/String; = "name"

.field public static final NODE:Ljava/lang/String; = "node"

.field public static final PRIVATE:Ljava/lang/String; = "private"

.field public static final PUB:Ljava/lang/String; = "pub"

.field public static final SHOW_DATA:Ljava/lang/String; = "data"

.field public static final SHOW_IMG_TEXT:Ljava/lang/String; = "image-text"

.field public static final SHOW_TEXT:Ljava/lang/String; = "text"


# instance fields
.field private attrObj:Lorg/json/JSONObject;

.field private id:J

.field private itemArrayObj:Lorg/json/JSONArray;

.field private nodeObj:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/xml/mode/Menual;->id:J

    return-void
.end method


# virtual methods
.method public getAttrObj()Lorg/json/JSONObject;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Menual;->attrObj:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getId()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/yanhua/femv2/xml/mode/Menual;->id:J

    return-wide v0
.end method

.method public getItemArrayObj()Lorg/json/JSONArray;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Menual;->itemArrayObj:Lorg/json/JSONArray;

    return-object v0
.end method

.method public getNodeObj()Lorg/json/JSONObject;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Menual;->nodeObj:Lorg/json/JSONObject;

    return-object v0
.end method

.method public setAttrObj(Lorg/json/JSONObject;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Menual;->attrObj:Lorg/json/JSONObject;

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 47
    iput-wide p1, p0, Lcom/yanhua/femv2/xml/mode/Menual;->id:J

    return-void
.end method

.method public setItemArrayObj(Lorg/json/JSONArray;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Menual;->itemArrayObj:Lorg/json/JSONArray;

    return-void
.end method

.method public setNodeObj(Lorg/json/JSONObject;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Menual;->nodeObj:Lorg/json/JSONObject;

    return-void
.end method
