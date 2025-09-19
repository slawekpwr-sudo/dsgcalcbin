.class public Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;
.super Ljava/lang/Object;
.source "UpdateCheckResInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/support/UpdateCheckResInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VersionsEntity"
.end annotation


# instance fields
.field public FileSize:I

.field public appType:Ljava/lang/String;

.field public appVersion:Ljava/lang/String;

.field public path:Ljava/lang/String;

.field public requiredAppVersion:Ljava/lang/String;

.field final synthetic this$0:Lcom/yanhua/femv2/support/UpdateCheckResInfo;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->this$0:Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 5

    .line 44
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    .line 45
    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    const-string v3, "[null]"

    if-nez v2, :cond_0

    move-object v2, v3

    :cond_0
    const/4 v4, 0x0

    aput-object v2, v1, v4

    const/4 v2, 0x1

    iget v4, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->FileSize:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x2

    iget-object v4, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->appType:Ljava/lang/String;

    if-nez v4, :cond_1

    move-object v4, v3

    :cond_1
    aput-object v4, v1, v2

    const/4 v2, 0x3

    .line 46
    iget-object v4, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->appVersion:Ljava/lang/String;

    if-nez v4, :cond_2

    move-object v4, v3

    :cond_2
    aput-object v4, v1, v2

    const/4 v2, 0x4

    iget-object v4, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->requiredAppVersion:Ljava/lang/String;

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    move-object v3, v4

    :goto_0
    aput-object v3, v1, v2

    const-string v2, "path:%s\nFileSize:%d\nappType:%s\nappVersion:%s\nrequiredAppVersion:%s\n"

    .line 44
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
