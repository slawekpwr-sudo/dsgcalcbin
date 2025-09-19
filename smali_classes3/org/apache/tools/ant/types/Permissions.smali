.class public Lorg/apache/tools/ant/types/Permissions;
.super Ljava/lang/Object;
.source "Permissions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/Permissions$Permission;,
        Lorg/apache/tools/ant/types/Permissions$MySM;
    }
.end annotation


# static fields
.field private static final PARAMS:[Ljava/lang/Class;

.field static synthetic class$java$lang$String:Ljava/lang/Class;


# instance fields
.field private active:Z

.field private delegateToOldSM:Z

.field private granted:Ljava/security/Permissions;

.field private grantedPermissions:Ljava/util/List;

.field private origSm:Ljava/lang/SecurityManager;

.field private revokedPermissions:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    .line 56
    sget-object v1, Lorg/apache/tools/ant/types/Permissions;->class$java$lang$String:Ljava/lang/Class;

    const-string v2, "java.lang.String"

    if-nez v1, :cond_0

    invoke-static {v2}, Lorg/apache/tools/ant/types/Permissions;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/types/Permissions;->class$java$lang$String:Ljava/lang/Class;

    :cond_0
    const/4 v3, 0x0

    aput-object v1, v0, v3

    const/4 v1, 0x1

    sget-object v3, Lorg/apache/tools/ant/types/Permissions;->class$java$lang$String:Ljava/lang/Class;

    if-nez v3, :cond_1

    invoke-static {v2}, Lorg/apache/tools/ant/types/Permissions;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lorg/apache/tools/ant/types/Permissions;->class$java$lang$String:Ljava/lang/Class;

    :cond_1
    aput-object v3, v0, v1

    sput-object v0, Lorg/apache/tools/ant/types/Permissions;->PARAMS:[Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/Permissions;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->grantedPermissions:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->revokedPermissions:Ljava/util/List;

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    .line 51
    iput-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->origSm:Ljava/lang/SecurityManager;

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/Permissions;->active:Z

    .line 73
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/Permissions;->delegateToOldSM:Z

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/types/Permissions;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lorg/apache/tools/ant/types/Permissions;->active:Z

    return p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/types/Permissions;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lorg/apache/tools/ant/types/Permissions;->delegateToOldSM:Z

    return p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/types/Permissions;)Ljava/security/Permissions;
    .locals 0

    .line 46
    iget-object p0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    return-object p0
.end method

.method static synthetic access$400(Lorg/apache/tools/ant/types/Permissions;)Ljava/lang/SecurityManager;
    .locals 0

    .line 46
    iget-object p0, p0, Lorg/apache/tools/ant/types/Permissions;->origSm:Ljava/lang/SecurityManager;

    return-object p0
.end method

.method static synthetic access$500(Lorg/apache/tools/ant/types/Permissions;)Ljava/util/List;
    .locals 0

    .line 46
    iget-object p0, p0, Lorg/apache/tools/ant/types/Permissions;->revokedPermissions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 56
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createPermission(Lorg/apache/tools/ant/types/Permissions$Permission;)Ljava/security/Permission;
    .locals 5

    .line 156
    :try_start_0
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 157
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getName()Ljava/lang/String;

    move-result-object v1

    .line 158
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getActions()Ljava/lang/String;

    move-result-object v2

    .line 159
    sget-object v3, Lorg/apache/tools/ant/types/Permissions;->PARAMS:[Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    .line 160
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/Permission;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 164
    :catch_0
    new-instance v0, Ljava/security/UnresolvedPermission;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getActions()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p1, v3}, Ljava/security/UnresolvedPermission;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/security/cert/Certificate;)V

    return-object v0
.end method

.method private init()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/security/Permissions;

    invoke-direct {v0}, Ljava/security/Permissions;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    .line 111
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->revokedPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, " does not contain a class."

    if-eqz v1, :cond_1

    .line 112
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Permissions$Permission;

    .line 113
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getClassName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Revoked permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->grantedPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 118
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Permissions$Permission;

    .line 119
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Permissions$Permission;->getClassName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 123
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/types/Permissions;->createPermission(Lorg/apache/tools/ant/types/Permissions$Permission;)Ljava/security/Permission;

    move-result-object v1

    .line 124
    iget-object v3, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    invoke-virtual {v3, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    goto :goto_1

    .line 120
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Granted permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 128
    :cond_3
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/net/SocketPermission;

    const-string v2, "localhost:1024-"

    const-string v3, "listen"

    invoke-direct {v1, v2, v3}, Ljava/net/SocketPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 129
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v2, "read"

    const-string v3, "java.version"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 130
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vendor"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 131
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vendor.url"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.class.version"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 133
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "os.name"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 134
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "os.version"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 135
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "os.arch"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 136
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "file.encoding"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 137
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "file.separator"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "path.separator"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "line.separator"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 140
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.specification.version"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 141
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.specification.vendor"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 142
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.specification.name"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 143
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vm.specification.version"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 144
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vm.specification.vendor"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 145
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vm.specification.name"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 146
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vm.version"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 147
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vm.vendor"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 148
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->granted:Ljava/security/Permissions;

    new-instance v1, Ljava/util/PropertyPermission;

    const-string v3, "java.vm.name"

    invoke-direct {v1, v3, v2}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    return-void
.end method


# virtual methods
.method public addConfiguredGrant(Lorg/apache/tools/ant/types/Permissions$Permission;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->grantedPermissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addConfiguredRevoke(Lorg/apache/tools/ant/types/Permissions$Permission;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->revokedPermissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized restoreSecurityManager()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 173
    :try_start_0
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/Permissions;->active:Z

    .line 174
    iget-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->origSm:Ljava/lang/SecurityManager;

    invoke-static {v0}, Ljava/lang/System;->setSecurityManager(Ljava/lang/SecurityManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setSecurityManager()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 100
    :try_start_0
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/Permissions;->origSm:Ljava/lang/SecurityManager;

    .line 101
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Permissions;->init()V

    .line 102
    new-instance v0, Lorg/apache/tools/ant/types/Permissions$MySM;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/types/Permissions$MySM;-><init>(Lorg/apache/tools/ant/types/Permissions;Lorg/apache/tools/ant/types/Permissions$1;)V

    invoke-static {v0}, Ljava/lang/System;->setSecurityManager(Ljava/lang/SecurityManager;)V

    const/4 v0, 0x1

    .line 103
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/Permissions;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
