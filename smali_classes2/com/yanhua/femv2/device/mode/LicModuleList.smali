.class public Lcom/yanhua/femv2/device/mode/LicModuleList;
.super Ljava/lang/Object;
.source "LicModuleList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;
    }
.end annotation


# static fields
.field private static final FILE:Ljava/lang/String; = "ModuleList.lic"

.field private static instance:Lcom/yanhua/femv2/device/mode/LicModuleList;


# instance fields
.field private moduleInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    .line 31
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Mini-Acdp"

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "ACDP-II"

    :goto_1
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 34
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    const-string v2, "ModuleList.lic"

    aput-object v2, v1, v0

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 35
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    invoke-static {v0}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/device/mode/LicModuleList$1;

    invoke-direct {v3, p0, v0}, Lcom/yanhua/femv2/device/mode/LicModuleList$1;-><init>(Lcom/yanhua/femv2/device/mode/LicModuleList;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/mode/LicModuleList;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/mode/LicModuleList;->initFromXml(Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/device/mode/LicModuleList;
    .locals 1

    .line 59
    sget-object v0, Lcom/yanhua/femv2/device/mode/LicModuleList;->instance:Lcom/yanhua/femv2/device/mode/LicModuleList;

    if-nez v0, :cond_0

    .line 60
    invoke-static {}, Lcom/yanhua/femv2/device/mode/LicModuleList;->init()V

    .line 61
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/mode/LicModuleList;->instance:Lcom/yanhua/femv2/device/mode/LicModuleList;

    return-object v0
.end method

.method public static init()V
    .locals 1

    .line 55
    new-instance v0, Lcom/yanhua/femv2/device/mode/LicModuleList;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/mode/LicModuleList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/device/mode/LicModuleList;->instance:Lcom/yanhua/femv2/device/mode/LicModuleList;

    return-void
.end method

.method private initFromXml(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    .line 87
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 88
    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p1

    const-string v2, "utf-8"

    .line 89
    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 90
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    const/4 v3, 0x1

    if-eq v2, v3, :cond_8

    const/4 v3, 0x2

    const-string v4, "dev"

    if-eq v2, v3, :cond_1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto/16 :goto_1

    .line 115
    :cond_0
    :try_start_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 116
    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->getLicId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 95
    :cond_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 96
    new-instance v0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;-><init>(Lcom/yanhua/femv2/device/mode/LicModuleList;)V

    goto/16 :goto_1

    :cond_2
    const-string v2, "lic"

    .line 97
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v0, :cond_7

    .line 99
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->setLicId(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v2, "name"

    .line 100
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz v0, :cond_7

    .line 102
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->setLicNameCn(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const-string v2, "name-en"

    .line 103
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v0, :cond_7

    .line 105
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->setLicNameEn(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const-string v2, "file"

    .line 106
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v0, :cond_7

    .line 108
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->setFile(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const-string v2, "date"

    .line 109
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    if-eqz v0, :cond_7

    .line 111
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->setDate(Ljava/lang/String;)V

    .line 120
    :cond_7
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 127
    :cond_8
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v1, v0

    goto :goto_4

    :catch_1
    move-exception p1

    .line 123
    :goto_2
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_9

    .line 127
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    .line 129
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9
    :goto_3
    return-void

    :goto_4
    if-eqz v1, :cond_a

    .line 127
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_5

    :catch_3
    move-exception v0

    .line 129
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 131
    :cond_a
    :goto_5
    throw p1
.end method


# virtual methods
.method public getModuleInfo(Ljava/lang/String;)Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;
    .locals 1

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 79
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public putModuleInfo(Ljava/lang/String;Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;)V
    .locals 1

    .line 66
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList;->moduleInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 70
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
