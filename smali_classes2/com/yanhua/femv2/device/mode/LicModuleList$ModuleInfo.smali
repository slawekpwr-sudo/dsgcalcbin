.class public Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;
.super Ljava/lang/Object;
.source "LicModuleList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/mode/LicModuleList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ModuleInfo"
.end annotation


# instance fields
.field private date:Ljava/lang/String;

.field private file:Ljava/lang/String;

.field private licId:Ljava/lang/String;

.field private licNameCn:Ljava/lang/String;

.field private licNameEn:Ljava/lang/String;

.field final synthetic this$0:Lcom/yanhua/femv2/device/mode/LicModuleList;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/device/mode/LicModuleList;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->this$0:Lcom/yanhua/femv2/device/mode/LicModuleList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/device/mode/LicModuleList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->this$0:Lcom/yanhua/femv2/device/mode/LicModuleList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    iput-object p2, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licId:Ljava/lang/String;

    .line 146
    iput-object p3, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licNameCn:Ljava/lang/String;

    .line 147
    iput-object p4, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licNameEn:Ljava/lang/String;

    .line 148
    iput-object p5, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->file:Ljava/lang/String;

    .line 149
    iput-object p6, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->date:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDate()Ljava/lang/String;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->date:Ljava/lang/String;

    return-object v0
.end method

.method public getFile()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->file:Ljava/lang/String;

    return-object v0
.end method

.method public getLicId()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licId:Ljava/lang/String;

    return-object v0
.end method

.method public getLicNameCn()Ljava/lang/String;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licNameCn:Ljava/lang/String;

    return-object v0
.end method

.method public getLicNameEn()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licNameEn:Ljava/lang/String;

    return-object v0
.end method

.method public setDate(Ljava/lang/String;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->date:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/lang/String;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->file:Ljava/lang/String;

    return-void
.end method

.method public setLicId(Ljava/lang/String;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licId:Ljava/lang/String;

    return-void
.end method

.method public setLicNameCn(Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licNameCn:Ljava/lang/String;

    return-void
.end method

.method public setLicNameEn(Ljava/lang/String;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->licNameEn:Ljava/lang/String;

    return-void
.end method
