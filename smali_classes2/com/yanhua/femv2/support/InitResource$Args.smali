.class Lcom/yanhua/femv2/support/InitResource$Args;
.super Ljava/lang/Object;
.source "InitResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/support/InitResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Args"
.end annotation


# static fields
.field private static fetchUrl:Ljava/lang/String; = null

.field private static final initFileName:Ljava/lang/String; = "0.zip"

.field private static langName:Ljava/lang/String; = null

.field private static storagePath:Ljava/lang/String; = null

.field private static unzipOutputDir:Ljava/lang/String; = null

.field private static final versionFileName:Ljava/lang/String; = "ZipAll.ver"


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 220
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->langName:Ljava/lang/String;

    .line 222
    sget-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->langName:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getDownloadInitZipUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->fetchUrl:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "temp"

    .line 224
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/4 v2, 0x1

    const-string v3, "0.zip"

    aput-object v3, v0, v2

    .line 223
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->storagePath:Ljava/lang/String;

    const-string v0, "CCDP_Web"

    .line 225
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->unzipOutputDir:Ljava/lang/String;

    .line 228
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 219
    sget-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->fetchUrl:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 219
    sget-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->storagePath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 219
    sput-object p0, Lcom/yanhua/femv2/support/InitResource$Args;->storagePath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 219
    sget-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->unzipOutputDir:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 219
    sput-object p0, Lcom/yanhua/femv2/support/InitResource$Args;->unzipOutputDir:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700()Ljava/lang/String;
    .locals 1

    .line 219
    sget-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->langName:Ljava/lang/String;

    return-object v0
.end method

.method public static refreshArgs()V
    .locals 1

    .line 231
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->langName:Ljava/lang/String;

    .line 232
    sget-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->langName:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getDownloadInitZipUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/InitResource$Args;->fetchUrl:Ljava/lang/String;

    return-void
.end method
