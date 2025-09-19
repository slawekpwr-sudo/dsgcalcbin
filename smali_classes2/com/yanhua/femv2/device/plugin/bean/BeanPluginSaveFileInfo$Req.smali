.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$Req;
.super Ljava/lang/Object;
.source "BeanPluginSaveFileInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Req"
.end annotation


# instance fields
.field public arrays:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$Req;->arrays:Ljava/util/ArrayList;

    return-void
.end method
