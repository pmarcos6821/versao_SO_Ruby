
# Programa para exibir informações detalhadas do sistema operacional

require 'rbconfig'
require 'sys/uname'
include Sys

arch = RbConfig::CONFIG['host_cpu']

uname = Uname.sysname rescue 'Desconhecido'
version = Uname.version rescue 'Desconhecido'
machine = Uname.machine rescue 'Desconhecido'
nodename = Uname.nodename rescue 'Desconhecido'

puts "\nInformações:"
puts "Sistema operacional: #{uname}"
puts "Versão: #{version}"
puts "Nome do computador: #{nodename}"
puts "Arquitetura: #{arch}"