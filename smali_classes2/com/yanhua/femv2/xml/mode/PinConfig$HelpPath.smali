.class public Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;
.super Ljava/lang/Object;
.source "PinConfig.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/xml/mode/PinConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HelpPath"
.end annotation


# instance fields
.field private icpPath:Ljava/lang/String;

.field private obpPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->obpPath:Ljava/lang/String;

    .line 139
    iput-object p2, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->icpPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getIcpPath()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->icpPath:Ljava/lang/String;

    return-object v0
.end method

.method public getObpPath()Ljava/lang/String;
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->obpPath:Ljava/lang/String;

    return-object v0
.end method

.method public setIcpPath(Ljava/lang/String;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->icpPath:Ljava/lang/String;

    return-void
.end method

.method public setObpPath(Ljava/lang/String;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->obpPath:Ljava/lang/String;

    return-void
.end method
