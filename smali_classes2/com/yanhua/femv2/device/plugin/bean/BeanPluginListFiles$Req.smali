.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;
.super Ljava/lang/Object;
.source "BeanPluginListFiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Req"
.end annotation


# instance fields
.field public curdir:Ljava/lang/String;

.field public ope:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;->curdir:Ljava/lang/String;

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;->ope:I

    return-void
.end method
